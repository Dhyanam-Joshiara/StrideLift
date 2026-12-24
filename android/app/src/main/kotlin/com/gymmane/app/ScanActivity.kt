package com.gymmane.app

import android.annotation.SuppressLint
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.content.res.ColorStateList
import android.content.res.Configuration
import android.graphics.Canvas
import android.graphics.Color
import android.graphics.Paint
import android.graphics.PorterDuff
import android.graphics.PorterDuffXfermode
import android.graphics.RectF
import android.graphics.Typeface
import android.graphics.drawable.GradientDrawable
import android.graphics.drawable.RippleDrawable
import android.os.Build
import android.os.Bundle
import android.os.VibrationEffect
import android.os.Vibrator
import android.os.VibratorManager
import android.util.Size
import android.util.TypedValue
import android.view.Gravity
import android.view.MotionEvent
import android.view.View
import android.view.ViewGroup
import android.view.WindowInsets
import android.view.WindowManager
import android.widget.FrameLayout
import android.widget.ImageView
import android.widget.LinearLayout
import android.widget.TextView
import androidx.camera.core.Camera
import androidx.camera.core.CameraSelector
import androidx.camera.core.FocusMeteringAction
import androidx.camera.core.ImageAnalysis
import androidx.camera.core.ImageProxy
import androidx.camera.core.Preview
import androidx.camera.core.resolutionselector.ResolutionSelector
import androidx.camera.core.resolutionselector.ResolutionStrategy
import androidx.camera.lifecycle.ProcessCameraProvider
import androidx.camera.view.PreviewView
import androidx.core.content.ContextCompat
import androidx.lifecycle.Lifecycle
import androidx.lifecycle.LifecycleOwner
import androidx.lifecycle.LifecycleRegistry
import com.google.zxing.BarcodeFormat
import com.google.zxing.Result
import java.util.concurrent.ExecutorService
import java.util.concurrent.Executors

class ScanActivity : Activity(), LifecycleOwner {
    private val registry = LifecycleRegistry(this)
    override val lifecycle: Lifecycle get() = registry

    private val worker: ExecutorService = Executors.newSingleThreadExecutor()
    private val reader = CodeReader()
    private var light = ByteArray(0)
    private var last = ""
    private var camera: Camera? = null

    @Volatile
    private var done = false

    private lateinit var picture: PreviewView
    private lateinit var hint: TextView
    private lateinit var torch: ImageView
    private val showHint = Runnable { hint.text = word("hint") }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        window.addFlags(WindowManager.LayoutParams.FLAG_KEEP_SCREEN_ON)
        setContentView(build())
        registry.handleLifecycleEvent(Lifecycle.Event.ON_CREATE)
        open()
    }

    override fun onStart() {
        super.onStart()
        registry.handleLifecycleEvent(Lifecycle.Event.ON_START)
    }

    override fun onResume() {
        super.onResume()
        registry.handleLifecycleEvent(Lifecycle.Event.ON_RESUME)
    }

    override fun onPause() {
        registry.handleLifecycleEvent(Lifecycle.Event.ON_PAUSE)
        super.onPause()
    }

    override fun onStop() {
        registry.handleLifecycleEvent(Lifecycle.Event.ON_STOP)
        super.onStop()
    }

    override fun onDestroy() {
        done = true
        hint.removeCallbacks(showHint)
        registry.handleLifecycleEvent(Lifecycle.Event.ON_DESTROY)
        worker.shutdown()
        super.onDestroy()
    }

    private fun word(key: String) = intent.getStringExtra(key) ?: ""

    private fun open() {
        val coming = ProcessCameraProvider.getInstance(this)
        coming.addListener({
            if (isFinishing || isDestroyed) return@addListener
            try {
                val provider = coming.get()
                val back = CameraSelector.DEFAULT_BACK_CAMERA
                val side = if (provider.hasCamera(back)) back else CameraSelector.DEFAULT_FRONT_CAMERA
                val shown = Preview.Builder().build()
                shown.setSurfaceProvider(picture.surfaceProvider)
                val size = ResolutionSelector.Builder()
                    .setResolutionStrategy(
                        ResolutionStrategy(Size(1280, 960), ResolutionStrategy.FALLBACK_RULE_CLOSEST_HIGHER_THEN_LOWER),
                    )
                    .build()
                val frames = ImageAnalysis.Builder()
                    .setBackpressureStrategy(ImageAnalysis.STRATEGY_KEEP_ONLY_LATEST)
                    .setResolutionSelector(size)
                    .build()
                frames.setAnalyzer(worker) { read(it) }
                provider.unbindAll()
                camera = provider.bindToLifecycle(this, side, shown, frames)
                torch.visibility = if (camera?.cameraInfo?.hasFlashUnit() == true) View.VISIBLE else View.INVISIBLE
            } catch (e: Exception) {
                end("failed")
            }
        }, ContextCompat.getMainExecutor(this))
    }

    private fun read(frame: ImageProxy) {
        try {
            if (done) return
            val plane = frame.planes[0]
            val width = frame.width
            val height = frame.height
            if (light.size != width * height) light = ByteArray(width * height)
            val buffer = plane.buffer
            for (y in 0 until height) {
                buffer.position(y * plane.rowStride)
                buffer.get(light, y * width, width)
            }
            val found = reader.find(light, width, height) ?: return
            if (!CodeReader.isProduct(found)) {
                runOnUiThread {
                    hint.text = word("noProduct")
                    hint.removeCallbacks(showHint)
                    hint.postDelayed(showHint, 3000)
                }
                return
            }
            val seen = "${found.barcodeFormat} ${found.text}"
            if (found.barcodeFormat != BarcodeFormat.QR_CODE && seen != last) {
                last = seen
                return
            }
            done = true
            runOnUiThread { take(found) }
        } catch (e: RuntimeException) {
            last = ""
        } finally {
            frame.close()
        }
    }

    private fun take(found: Result) {
        if (isFinishing || isDestroyed) return
        buzz()
        val answer = Intent()
        for ((key, value) in CodeReader.answer(found)) answer.putExtra(key, value)
        setResult(RESULT_OK, answer)
        finish()
    }

    private fun end(way: String) {
        done = true
        setResult(RESULT_OK, Intent().putExtra("end", way))
        finish()
    }

    @Suppress("DEPRECATION")
    private fun buzz() {
        try {
            val vibrator = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                (getSystemService(Context.VIBRATOR_MANAGER_SERVICE) as VibratorManager).defaultVibrator
            } else {
                getSystemService(Context.VIBRATOR_SERVICE) as Vibrator
            }
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                vibrator.vibrate(VibrationEffect.createOneShot(70, VibrationEffect.DEFAULT_AMPLITUDE))
            } else {
                vibrator.vibrate(70)
            }
        } catch (e: Exception) {
        }
    }

    private fun dp(n: Int) = (n * resources.displayMetrics.density + 0.5f).toInt()

    private fun font(name: String): Typeface = try {
        Typeface.createFromAsset(assets, "flutter_assets/assets/fonts/StrideSans-$name.ttf")
    } catch (e: RuntimeException) {
        Typeface.DEFAULT_BOLD
    }

    private fun text(words: String, size: Float, weight: String) = TextView(this).apply {
        text = words
        setTextColor(Color.WHITE)
        setTextSize(TypedValue.COMPLEX_UNIT_SP, size)
        typeface = font(weight)
        gravity = Gravity.CENTER
        includeFontPadding = false
    }

    private fun pill(fill: Int, corner: Int): RippleDrawable {
        val shape = GradientDrawable().apply {
            setColor(fill)
            cornerRadius = dp(corner).toFloat()
        }
        return RippleDrawable(ColorStateList.valueOf(0x33FFFFFF), shape, null)
    }

    private fun round(icon: Int, label: String, onTap: () -> Unit) = ImageView(this).apply {
        setImageResource(icon)
        scaleType = ImageView.ScaleType.CENTER
        background = pill(GLASS, 24)
        contentDescription = label
        isFocusable = true
        setOnClickListener { onTap() }
        layoutParams = LinearLayout.LayoutParams(dp(48), dp(48))
    }

    private fun button(words: String, onTap: () -> Unit) = text(words, 15f, "Bold").apply {
        background = pill(GLASS, 14)
        minHeight = dp(50)
        setPadding(dp(14), dp(10), dp(14), dp(10))
        isFocusable = true
        setOnClickListener { onTap() }
    }

    @SuppressLint("ClickableViewAccessibility")
    private fun build(): View {
        val accent = intent.getIntExtra("accent", 0xFF86ABFF.toInt())
        val onAccent = intent.getIntExtra("onAccent", Color.BLACK)
        val wide = resources.configuration.orientation == Configuration.ORIENTATION_LANDSCAPE

        picture = PreviewView(this).apply {
            implementationMode = PreviewView.ImplementationMode.COMPATIBLE
            scaleType = PreviewView.ScaleType.FILL_CENTER
            setOnTouchListener { _, event ->
                if (event.action == MotionEvent.ACTION_UP) focus(event.x, event.y)
                true
            }
        }
        val frame = FrameView(this, accent, resources.displayMetrics.density)
        hint = text(word("hint"), 15f, "SemiBold").apply {
            accessibilityLiveRegion = View.ACCESSIBILITY_LIVE_REGION_POLITE
            setLineSpacing(0f, 1.2f)
            setPadding(dp(8), dp(12), dp(8), dp(14))
        }
        torch = round(R.drawable.ic_scan_light, word("light")) {}.apply {
            visibility = View.INVISIBLE
            setOnClickListener {
                val on = !isSelected
                isSelected = on
                background = pill(if (on) accent else GLASS, 24)
                imageTintList = ColorStateList.valueOf(if (on) onAccent else Color.WHITE)
                camera?.cameraControl?.enableTorch(on)
            }
        }
        val top = LinearLayout(this).apply {
            gravity = Gravity.CENTER_VERTICAL
            addView(round(R.drawable.ic_scan_close, word("close")) { finish() })
            addView(text(word("title"), 17f, "Bold"), LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.WRAP_CONTENT, 1f))
            addView(torch)
        }
        val space = View(this)
        val ways = LinearLayout(this).apply {
            orientation = if (wide) LinearLayout.HORIZONTAL else LinearLayout.VERTICAL
            for ((i, way) in listOf("type", "photo").withIndex()) {
                val params = if (wide) {
                    LinearLayout.LayoutParams(0, ViewGroup.LayoutParams.MATCH_PARENT, 1f).apply { if (i > 0) marginStart = dp(10) }
                } else {
                    LinearLayout.LayoutParams(ViewGroup.LayoutParams.MATCH_PARENT, ViewGroup.LayoutParams.WRAP_CONTENT)
                        .apply { if (i > 0) topMargin = dp(10) }
                }
                addView(button(word(way)) { end(way) }, params)
            }
        }
        val column = LinearLayout(this).apply {
            orientation = LinearLayout.VERTICAL
            val full = ViewGroup.LayoutParams.MATCH_PARENT
            val wrap = ViewGroup.LayoutParams.WRAP_CONTENT
            addView(top, LinearLayout.LayoutParams(full, wrap))
            addView(space, LinearLayout.LayoutParams(full, 0, 1f))
            addView(hint, LinearLayout.LayoutParams(full, wrap))
            addView(ways, LinearLayout.LayoutParams(full, wrap))
        }
        val edge = dp(16)
        column.setPadding(edge, edge, edge, edge)
        space.addOnLayoutChangeListener { v, _, _, _, _, _, _, _, _ ->
            frame.aim(v.left.toFloat(), v.top.toFloat(), v.right.toFloat(), v.bottom.toFloat())
        }
        return FrameLayout(this).apply {
            setBackgroundColor(Color.BLACK)
            addView(picture)
            addView(frame)
            addView(column)
            setOnApplyWindowInsetsListener { _, insets ->
                val safe = edges(insets)
                column.setPadding(edge + safe[0], edge + safe[1], edge + safe[2], edge + safe[3])
                insets
            }
        }
    }

    @Suppress("DEPRECATION")
    private fun edges(insets: WindowInsets): IntArray {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            val i = insets.getInsets(WindowInsets.Type.systemBars() or WindowInsets.Type.displayCutout())
            return intArrayOf(i.left, i.top, i.right, i.bottom)
        }
        return intArrayOf(
            insets.systemWindowInsetLeft,
            insets.systemWindowInsetTop,
            insets.systemWindowInsetRight,
            insets.systemWindowInsetBottom,
        )
    }

    private fun focus(x: Float, y: Float) {
        val control = camera?.cameraControl ?: return
        control.startFocusAndMetering(FocusMeteringAction.Builder(picture.meteringPointFactory.createPoint(x, y)).build())
    }

    private class FrameView(context: Context, accent: Int, private val density: Float) : View(context) {
        private val hole = RectF()
        private val clear = Paint(Paint.ANTI_ALIAS_FLAG).apply { xfermode = PorterDuffXfermode(PorterDuff.Mode.CLEAR) }
        private val line = Paint(Paint.ANTI_ALIAS_FLAG).apply {
            color = accent
            style = Paint.Style.STROKE
            strokeWidth = 3.5f * density
        }

        init {
            setLayerType(LAYER_TYPE_HARDWARE, null)
            importantForAccessibility = IMPORTANT_FOR_ACCESSIBILITY_NO
        }

        fun aim(left: Float, top: Float, right: Float, bottom: Float) {
            val width = minOf(right - left, 360 * density)
            val height = minOf(width * 0.62f, bottom - top - 20 * density)
            val x = (left + right) / 2
            val y = (top + bottom) / 2
            hole.set(x - width / 2, y - height / 2, x + width / 2, y + height / 2)
            invalidate()
        }

        override fun onDraw(canvas: Canvas) {
            canvas.drawColor(0x99000000.toInt())
            if (hole.height() <= 0) return
            val round = 20 * density
            canvas.drawRoundRect(hole, round, round, clear)
            canvas.drawRoundRect(hole, round, round, line)
        }
    }

    companion object {
        private const val GLASS = 0x59000000
    }
}
