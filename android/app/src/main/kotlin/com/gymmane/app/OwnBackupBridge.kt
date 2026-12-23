package com.gymmane.app

import android.Manifest
import android.app.Activity
import android.content.ContentUris
import android.content.ContentValues
import android.content.Context
import android.content.Intent
import android.content.pm.PackageManager
import android.net.Uri
import android.os.Build
import android.os.Environment
import android.provider.DocumentsContract
import android.provider.MediaStore
import androidx.annotation.RequiresApi
import io.flutter.plugin.common.MethodChannel
import java.io.File
import java.io.InputStream
import java.util.zip.CRC32

object OwnBackupBridge {
    const val CHANNEL = "gymmane/ownbackup"
    private const val FOLDER = "StrideLift"
    private const val PICK_REQUEST = 4273
    private const val PERMISSION_REQUEST = 4274
    private var picking: MethodChannel.Result? = null
    private var asking: MethodChannel.Result? = null

    fun attach(activity: Activity, channel: MethodChannel) {
        channel.setMethodCallHandler { call, result ->
            val context = activity.applicationContext
            val name = call.argument<String>("name") ?: ""
            val path = call.argument<String>("path") ?: ""
            when (call.method) {
                "state" -> result.success(mapOf("sdk" to Build.VERSION.SDK_INT, "granted" to granted(activity)))
                "ask" -> ask(activity, result)
                "pick" -> pick(activity, result)
                "list" -> work(activity, result, emptyList<Any>()) { list(context) }
                "write" -> work(activity, result, false) { write(context, File(path), name) }
                "read" -> work(activity, result, false) { read(context, name, File(path)) }
                "delete" -> work(activity, result, false) { delete(context, name) }
                else -> result.notImplemented()
            }
        }
    }

    private fun work(activity: Activity, result: MethodChannel.Result, failed: Any, job: () -> Any) {
        Thread {
            val answer = try {
                job()
            } catch (e: Exception) {
                failed
            }
            activity.runOnUiThread { result.success(answer) }
        }.start()
    }

    private val ownsFiles get() = Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q

    private fun granted(context: Context): Boolean =
        ownsFiles || context.checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED

    private fun ask(activity: Activity, result: MethodChannel.Result) {
        if (granted(activity)) {
            result.success(true)
            return
        }
        asking?.success(false)
        asking = result
        activity.requestPermissions(arrayOf(Manifest.permission.WRITE_EXTERNAL_STORAGE), PERMISSION_REQUEST)
    }

    fun onPermissionResult(requestCode: Int, grantResults: IntArray): Boolean {
        if (requestCode != PERMISSION_REQUEST) return false
        asking?.success(grantResults.firstOrNull() == PackageManager.PERMISSION_GRANTED)
        asking = null
        return true
    }

    private fun pick(activity: Activity, result: MethodChannel.Result) {
        picking?.success(null)
        picking = result
        val intent = Intent(Intent.ACTION_OPEN_DOCUMENT)
            .addCategory(Intent.CATEGORY_OPENABLE)
            .setType("*/*")
            .putExtra(
                Intent.EXTRA_MIME_TYPES,
                arrayOf("application/zip", "application/x-zip-compressed", "application/json", "application/octet-stream"),
            )
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            intent.putExtra(
                DocumentsContract.EXTRA_INITIAL_URI,
                DocumentsContract.buildDocumentUri(
                    "com.android.externalstorage.documents",
                    "primary:${Environment.DIRECTORY_DOCUMENTS}/$FOLDER",
                ),
            )
        }
        try {
            activity.startActivityForResult(intent, PICK_REQUEST)
        } catch (e: Exception) {
            picking = null
            result.success(null)
        }
    }

    fun onActivityResult(activity: Activity, requestCode: Int, resultCode: Int, data: Intent?): Boolean {
        if (requestCode != PICK_REQUEST) return false
        val result = picking ?: return true
        picking = null
        val uri = data?.data
        if (resultCode != Activity.RESULT_OK || uri == null) {
            result.success(null)
            return true
        }
        val context = activity.applicationContext
        work(activity, result, "") {
            val target = File(context.cacheDir, "picked-backup")
            if (save(context.contentResolver.openInputStream(uri), target)) target.path else ""
        }
        return true
    }

    private fun list(context: Context): List<Map<String, Any>> =
        if (ownsFiles) {
            entries(context).map { mapOf("name" to it.second, "size" to it.third) }
        } else {
            folder().listFiles().orEmpty()
                .filter { it.isFile && it.name.endsWith(".zip") }
                .map { mapOf("name" to it.name, "size" to it.length()) }
        }

    private fun write(context: Context, source: File, name: String): Boolean {
        if (!granted(context) || !source.isFile || name.isEmpty()) return false
        return if (ownsFiles) writeShared(context, source, name) else writePlain(source, name)
    }

    @RequiresApi(Build.VERSION_CODES.Q)
    private fun writeShared(context: Context, source: File, name: String): Boolean {
        val resolver = context.contentResolver
        val values = ContentValues().apply {
            put(MediaStore.MediaColumns.DISPLAY_NAME, name)
            put(MediaStore.MediaColumns.MIME_TYPE, "application/zip")
            put(MediaStore.MediaColumns.RELATIVE_PATH, "${Environment.DIRECTORY_DOCUMENTS}/$FOLDER")
            put(MediaStore.MediaColumns.IS_PENDING, 1)
        }
        val uri = resolver.insert(files(), values) ?: return false
        try {
            val out = resolver.openOutputStream(uri, "w")
            if (out != null) {
                out.use { target -> source.inputStream().use { it.copyTo(target) } }
                if (sum(resolver.openInputStream(uri)) == sum(source.inputStream())) {
                    val done = ContentValues().apply { put(MediaStore.MediaColumns.IS_PENDING, 0) }
                    if (resolver.update(uri, done, null, null) > 0) return true
                }
            }
        } catch (e: Exception) {
        }
        try {
            resolver.delete(uri, null, null)
        } catch (e: Exception) {
        }
        return false
    }

    private fun writePlain(source: File, name: String): Boolean {
        val dir = folder()
        if (!dir.isDirectory && !dir.mkdirs()) return false
        val draft = File(dir, ".$name.part")
        val ok = save(source.inputStream(), draft) &&
            sum(draft.inputStream()) == sum(source.inputStream()) &&
            draft.renameTo(File(dir, name))
        if (!ok) draft.delete()
        return ok
    }

    private fun read(context: Context, name: String, target: File): Boolean {
        if (!ownsFiles) return save(File(folder(), name).inputStream(), target)
        val id = entries(context).firstOrNull { it.second == name }?.first ?: return false
        return save(context.contentResolver.openInputStream(ContentUris.withAppendedId(files(), id)), target)
    }

    private fun delete(context: Context, name: String): Boolean {
        if (!ownsFiles) return File(folder(), name).delete()
        val id = entries(context).firstOrNull { it.second == name }?.first ?: return false
        return context.contentResolver.delete(ContentUris.withAppendedId(files(), id), null, null) > 0
    }

    @RequiresApi(Build.VERSION_CODES.Q)
    private fun entries(context: Context): List<Triple<Long, String, Long>> {
        val found = mutableListOf<Triple<Long, String, Long>>()
        context.contentResolver.query(
            files(),
            arrayOf(MediaStore.MediaColumns._ID, MediaStore.MediaColumns.DISPLAY_NAME, MediaStore.MediaColumns.SIZE),
            "${MediaStore.MediaColumns.RELATIVE_PATH} IN (?, ?)",
            arrayOf("${Environment.DIRECTORY_DOCUMENTS}/$FOLDER/", "${Environment.DIRECTORY_DOCUMENTS}/$FOLDER"),
            null,
        )?.use {
            while (it.moveToNext()) {
                val name = it.getString(1) ?: continue
                if (name.endsWith(".zip")) found.add(Triple(it.getLong(0), name, it.getLong(2)))
            }
        }
        return found
    }

    @RequiresApi(Build.VERSION_CODES.Q)
    private fun files(): Uri = MediaStore.Files.getContentUri(MediaStore.VOLUME_EXTERNAL_PRIMARY)

    @Suppress("DEPRECATION")
    private fun folder() = File(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS), FOLDER)

    private fun save(input: InputStream?, target: File): Boolean {
        if (input == null) return false
        input.use { from -> target.outputStream().use { from.copyTo(it) } }
        return true
    }

    private fun sum(input: InputStream?): Long {
        val crc = CRC32()
        val buffer = ByteArray(64 * 1024)
        input?.use {
            while (true) {
                val read = it.read(buffer)
                if (read < 0) break
                crc.update(buffer, 0, read)
            }
        } ?: return -1
        return crc.value
    }
}
