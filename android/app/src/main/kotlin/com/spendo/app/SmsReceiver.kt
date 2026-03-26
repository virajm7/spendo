package com.spendo.app

import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.provider.Telephony

class SmsReceiver : BroadcastReceiver() {

    override fun onReceive(context: Context, intent: Intent) {
        if (intent.action == "android.provider.Telephony.SMS_RECEIVED") {

            val messages = Telephony.Sms.Intents.getMessagesFromIntent(intent)

            for (sms in messages) {
                val message = sms.messageBody

                val prefs = context.getSharedPreferences("sms_store", Context.MODE_PRIVATE)
                val existing = prefs.getStringSet("sms_list", mutableSetOf())?.toMutableSet() ?: mutableSetOf()

                existing.add(message)

                prefs.edit().putStringSet("sms_list", existing).apply()
            }
        }
    }
}