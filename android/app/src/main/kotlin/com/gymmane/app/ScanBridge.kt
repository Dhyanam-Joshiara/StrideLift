package com.gymmane.app

import android.Manifest
import android.app.Activity
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import io.flutter.plugin.common.MethodChannel

object ScanBridge {
    const val CHANNEL = "gymmane/scan"
    private const val SCAN_REQUEST = 4281
    private const val PERMISSION_REQUEST = 4282
    private const val NOTES = "gymmane_scan"
    private const val REFUSED = "refused"
    private var scanning: MethodChannel.Result? = null
    private var asking: MethodChannel.Result? = null

    fun attach(activity: Activity, channel: MethodChannel) {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "state" -> result.success(
                    mapOf(
                        "camera" to activity.packageManager.hasSystemFeature(PackageManager.FEATURE_CAMERA_ANY),
                        "granted" to granted(activity),
                    ),
                )
                "ask" -> ask(activity, result)
                "scan" -> scan(activity, call.arguments as? Map<*, *> ?: emptyMap<String, Any>(), result)
                "read" -> read(activity, call.argument<String>("path") ?: "", result)
                else -> result.notImplemented()
            }
        }
    }

    private fun granted(context: Context): Boolean =
        context.checkSelfPermission(Manifest.permission.CAMERA) == PackageManager.PERMISSION_GRANTED

    private fun ask(activity: Activity, result: MethodChannel.Result) {
        if (granted(activity)) {
            result.success("granted")
            return
        }
        asking?.success("refused")
        asking = result
        activity.requestPermissions(arrayOf(Manifest.permission.CAMERA), PERMISSION_REQUEST)
    }

    fun onPermissionResult(activity: Activity, requestCode: Int, grantResults: IntArray): Boolean {
        if (requestCode != PERMISSION_REQUEST) return false
        val result = asking
        asking = null
        if (grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED) {
            result?.success("granted")
            return true
        }
        val notes = activity.getSharedPreferences(NOTES, Context.MODE_PRIVATE)
        if (activity.shouldShowRequestPermissionRationale(Manifest.permission.CAMERA)) {
            notes.edit().putBoolean(REFUSED, true).apply()
            result?.success("refused")
        } else {
            result?.success(if (notes.getBoolean(REFUSED, false)) "blocked" else "refused")
        }
        return true
    }

    private fun scan(activity: Activity, look: Map<*, *>, result: MethodChannel.Result) {
        scanning?.success(null)
        scanning = result
        val intent = Intent(activity, ScanActivity::class.java)
        for ((key, value) in look) {
            when (value) {
                is String -> intent.putExtra("$key", value)
                is Number -> intent.putExtra("$key", value.toInt())
            }
        }
        try {
            activity.startActivityForResult(intent, SCAN_REQUEST)
        } catch (e: Exception) {
            scanning = null
            result.success(mapOf("end" to "failed"))
        }
    }

    fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != SCAN_REQUEST) return false
        val result = scanning ?: return true
        scanning = null
        val end = data?.getStringExtra("end")
        if (resultCode != Activity.RESULT_OK || end == null) {
            result.success(null)
        } else {
            result.success(
                mapOf(
                    "end" to end,
                    "text" to (data.getStringExtra("text") ?: ""),
                    "format" to (data.getStringExtra("format") ?: ""),
                ),
            )
        }
        return true
    }

    private fun read(activity: Activity, path: String, result: MethodChannel.Result) {
        Thread {
            val found = try {
                CodeReader.readPhoto(path)
            } catch (e: Exception) {
                null
            } catch (e: OutOfMemoryError) {
                null
            }
            activity.runOnUiThread { result.success(found) }
        }.start()
    }
}
