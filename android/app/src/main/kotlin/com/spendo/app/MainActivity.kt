package com.spendo.app

import android.content.Context
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity: FlutterActivity() {

    private val CHANNEL = "sms_channel"

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)

        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL)
            .setMethodCallHandler { call, result ->

                if (call.method == "getSmsList") {

                    val prefs = getSharedPreferences("sms_store", Context.MODE_PRIVATE)
                    val smsList = prefs.getStringSet("sms_list", mutableSetOf())?.toList()
                        ?: listOf()

                    // 🔥 clear after reading
                    prefs.edit().remove("sms_list").apply()

                    result.success(smsList)
                }
            }
    }
}