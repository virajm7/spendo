import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl =
      "https://sms-ai-microservice.onrender.com";

  static Future<Map<String, dynamic>?> parseSms({
    required String message,
    required String userId,
  }) async {
    try {
      final response = await http.post(
        Uri.parse("$baseUrl/api/parse-sms"),
        headers: {
          "Content-Type": "application/json",
        },
        body: jsonEncode({
          "message": message,
          "user_id": userId,
        }),
      );

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        print("✅ API SUCCESS: $data");

        return data; // 🔥 DO NOT BLOCK HERE
      } else {
        print("❌ API error: ${response.statusCode}");
        return null;
      }
    } catch (e) {
      print("❌ API exception: $e");
      return null;
    }
  }
}