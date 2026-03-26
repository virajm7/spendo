class SmsFilterService {
  static bool isTransactionSms(String sms) {
    final text = sms.toLowerCase();

    print("🔍 Checking SMS: $text");

    // ❌ Ignore spam
    final ignoreKeywords = [
      "otp",
      "password",
      "verification",
      "code",
      "login",
    ];

    for (var word in ignoreKeywords) {
      if (text.contains(word)) {
        print("❌ Ignored (OTP/SPAM)");
        return false;
      }
    }

    // ✅ Detect transaction words
    final transactionKeywords = [
      "debited",
      "credited",
      "withdrawn",
      "paid",
      "spent",
      "received",
      "sent",
    ];

    final hasTransactionWord =
        transactionKeywords.any((word) => text.contains(word));

    // ✅ Detect ANY valid amount (strict but flexible)
    final amountRegex = RegExp(
      r'\b\d{1,6}(\.\d{1,2})?\b', // 50, 84.00, 125 etc
    );

    final hasAmount = amountRegex.hasMatch(text);

    print("👉 hasTransactionWord: $hasTransactionWord");
    print("👉 hasAmount: $hasAmount");

    if (hasTransactionWord && hasAmount) {
      print("✅ Transaction detected");
      return true;
    }

    print("❌ Not transaction");
    return false;
  }
}