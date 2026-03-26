import 'package:permission_handler/permission_handler.dart';

class PermissionService {
  static Future<void> requestPermissions() async {
    var smsStatus = await Permission.sms.request();

    if (!smsStatus.isGranted) {
      print("SMS permission denied");
    } else {
      print("SMS permission granted");
    }
  }
}