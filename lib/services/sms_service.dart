import 'package:flutter/services.dart';

class SmsService {
  static const platform = MethodChannel('sms_channel');

  static Future<List<String>> getSmsList() async {
    try {
      final List<dynamic> result =
          await platform.invokeMethod('getSmsList');

      return result.map((e) => e.toString()).toList();
    } catch (e) {
      return [];
    }
  }
}