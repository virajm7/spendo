import 'sms_service.dart';
import 'sms_filter_service.dart';
import 'api_service.dart';
import 'firestore_service.dart';
import 'dart:convert';
import 'package:crypto/crypto.dart';

class SmsProcessor {
  final FirestoreService db = FirestoreService();

  Future<void> processAllSms(String userId) async {
    final messages = await SmsService.getSmsList();

    print("📩 Total SMS: ${messages.length}");

    for (var msg in messages) {
      await _processSingleSms(msg, userId);
    }
  }

  Future<void> _processSingleSms(String message, String userId) async {
    print("➡️ Checking: $message");

    // FILTER
    if (!SmsFilterService.isTransactionSms(message)) {
      print("❌ Not transaction");
      return;
    }

    print("✅ Passed filter");

    // 🔥 DUPLICATE CHECK (HASH)
    final hash = md5.convert(utf8.encode(message)).toString();

    final exists = await db.checkDuplicate(hash);
    if (exists) {
      print("⚠️ Duplicate skipped");
      return;
    }

    // API
    final result = await ApiService.parseSms(
      message: message,
      userId: userId,
    );

    if (result == null) {
      print("❌ API failed");
      return;
    }

    result['hash'] = hash;

    // SAVE
    await db.saveTransaction(result);

    print("💾 Saved");
  }
}