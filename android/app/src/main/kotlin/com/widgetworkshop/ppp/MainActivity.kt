package com.widgetworkshop.ppp

import android.content.Intent
import android.util.Log
import androidx.annotation.NonNull
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.EventChannel

class MainActivity: FlutterActivity() {
    private val CHANNEL = "com.widgetworkshop.ppp/openUrlEvents"

    companion object {
        val handler = UrlOpenEventStreamHandler()
    }

    override fun configureFlutterEngine(@NonNull flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        Log.d("[cs]", "configure flutter engine!")

        val urlOpenEventChannel = EventChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
        urlOpenEventChannel.setStreamHandler(handler)

        intent.data?.let {
            val theMessage = "started with $it" //started with content://com.android.externalstorage.documents/document/primary%3ADownload%2Fimport-test.ppp
            handler.passAMessage(theMessage)
        }
    }



    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        val theMessage = "the new intent: $intent" //the new intent: Intent { act=android.intent.action.VIEW dat=content://com.android.externalstorage.documents/document/primary:Download/import-test.ppp flg=0x10400001 cmp=com.widgetworkshop.ppp/.MainActivity }
        Log.d("[cs]", "ANDROID-PLUGIN: $theMessage")
        handler.passAMessage(theMessage)
    }


}

class UrlOpenEventStreamHandler() : EventChannel.StreamHandler {
    private var eventSink: EventChannel.EventSink? = null
    private var pendingMessage: String? = null

    init {
        Log.d("[cs]", "what's happening")
    }

    override fun onListen(arguments: Any?, events: EventChannel.EventSink?) {
        eventSink = events

        pendingMessage?.let {
            passAMessage(it)
            pendingMessage = null
        }
    }

    override fun onCancel(arguments: Any?) {
        eventSink = null
    }

    fun passAMessage(message: String) {
        if (eventSink == null) {
            pendingMessage = message
        } else {
            eventSink?.success(message)
        }
    }
}
