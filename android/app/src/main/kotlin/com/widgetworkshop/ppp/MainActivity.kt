package com.widgetworkshop.ppp

import android.content.Intent
import android.net.Uri
import android.provider.OpenableColumns
import android.util.Log
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel
import java.io.File
import java.io.FileInputStream
import java.io.FileOutputStream
import android.os.Bundle
import android.os.Build
import android.view.View
import android.view.Window
import android.view.WindowManager

class MainActivity : FlutterActivity() {
    private val CHANNEL = "com.widgetworkshop.ppp/openUrlEvents"

    companion object {
        val handler = UrlOpenEventStreamHandler()
    }

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        configureStatusBarForFullscreenFlutterExperience()
    }

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        val urlOpenEventChannel = EventChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        urlOpenEventChannel.setStreamHandler(handler)

        intent.data?.let { uri ->
            copyTemp(uri)?.let { file -> handler.passAMessage(file) }
        }
    }

    private fun copyTemp(fileUri: Uri): String? {
        val contentType = contentResolver.getType(fileUri)
        Log.d("[cs]", "contentType = $contentType")
        contentResolver.query(fileUri, null, null, null, null)?.use { cursor ->
            val nameIndex = cursor.getColumnIndex(OpenableColumns.DISPLAY_NAME)
            val sizeIndex = cursor.getColumnIndex(OpenableColumns.SIZE)
            cursor.moveToFirst()
            val fileName = cursor.getString(nameIndex)
            val fileSize = cursor.getLong(sizeIndex)
            Log.d("[cs]", "name = $fileName \nsize = $fileSize")

            if (!fileName.endsWith("ppp", true)) return null

            val copiedFile = File(applicationContext.cacheDir, "import_ppp.zip")
            val fd = contentResolver.openFileDescriptor(fileUri, "r")?.fileDescriptor
            fd?.also { fileDescriptor ->
                val inputStream = FileInputStream(fileDescriptor)
                val outputStream = FileOutputStream(copiedFile)
                inputStream.copyTo(outputStream)
                inputStream.close()
                outputStream.close()
                return copiedFile.absolutePath
            }
        }
        return null
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        //Log.d("[cs]", "new intent")
        intent.data?.let { uri ->
            copyTemp(uri)?.let { file -> handler.passAMessage(file) }
        }
    }

    private fun configureStatusBarForFullscreenFlutterExperience() {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.M) {
            //https://github.com/flutter/flutter/issues/64001
            val window: Window = getWindow()
            window.addFlags(WindowManager.LayoutParams.FLAG_DRAWS_SYSTEM_BAR_BACKGROUNDS)
            window.statusBarColor = 0x00000000
            window.decorView.systemUiVisibility = View.SYSTEM_UI_FLAG_LIGHT_STATUS_BAR
        }
    }
}

class UrlOpenEventStreamHandler() : EventChannel.StreamHandler {
    private var eventSink: EventChannel.EventSink? = null
    private var pendingMessage: String? = null

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        //Log.d("cs", "onListen()")
        eventSink = events
        //Log.d("cs", "pendingMessage = " + pendingMessage)
        pendingMessage?.let {
            //Log.d("cs", "it = " + it)
            passAMessage(it)
            pendingMessage = null
        }
    }

    override fun onCancel(arguments: Any?) {
        //Log.d("cs", "onCancel()")
        eventSink = null
    }

    fun passAMessage(message: String) {
        //Log.d("cs", "eventSink = $eventSink, message = $message")
        if (eventSink == null) {
            pendingMessage = message
        } else {
            eventSink?.success(message)
        }
    }
}
