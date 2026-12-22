package com.gymmane.app

import android.app.Activity
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import androidx.core.content.FileProvider
import io.flutter.plugin.common.MethodChannel
import java.io.File

object UpdateBridge {
    const val CHANNEL = "gymmane/update"
    private const val APK = "application/vnd.android.package-archive"

    fun attach(activity: Activity, channel: MethodChannel) {
        channel.setMethodCallHandler { call, result ->
            when (call.method) {
                "info" -> result.success(mapOf("abi" to abi(), "store" to fromStore(activity)))
                "allowed" -> result.success(allowed(activity))
                "allow" -> result.success(allow(activity))
                "install" -> result.success(install(activity, call.argument<String>("path")))
                else -> result.notImplemented()
            }
        }
    }

    private fun abi(): String =
        Build.SUPPORTED_ABIS.firstOrNull { it == "arm64-v8a" || it == "armeabi-v7a" } ?: ""

    @Suppress("DEPRECATION")
    private fun fromStore(activity: Activity): Boolean = try {
        val pm = activity.packageManager
        val installer = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.R) {
            pm.getInstallSourceInfo(activity.packageName).installingPackageName
        } else {
            pm.getInstallerPackageName(activity.packageName)
        }
        installer == "com.android.vending"
    } catch (_: Exception) {
        false
    }

    private fun allowed(activity: Activity): Boolean =
        Build.VERSION.SDK_INT < Build.VERSION_CODES.O || activity.packageManager.canRequestPackageInstalls()

    private fun allow(activity: Activity): Boolean {
        if (Build.VERSION.SDK_INT < Build.VERSION_CODES.O) return true
        return start(
            activity,
            Intent(Settings.ACTION_MANAGE_UNKNOWN_APP_SOURCES, Uri.parse("package:${activity.packageName}")),
        )
    }

    private fun install(activity: Activity, path: String?): Boolean {
        val file = File(path ?: return false).canonicalFile
        val folder = File(activity.cacheDir, "updates").canonicalFile
        if (file.parentFile != folder || !file.isFile) return false
        val uri = FileProvider.getUriForFile(activity, "${activity.packageName}.stories", file)
        return start(
            activity,
            Intent(Intent.ACTION_VIEW)
                .setDataAndType(uri, APK)
                .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION),
        )
    }

    private fun start(activity: Activity, intent: Intent): Boolean = try {
        activity.startActivity(intent)
        true
    } catch (_: Exception) {
        false
    }
}
