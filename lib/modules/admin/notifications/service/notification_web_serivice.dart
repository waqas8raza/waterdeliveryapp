import 'dart:convert';

import 'package:http/http.dart' as http;

class FCMService {
  static const String _serverKey =
      "BErENZVeHrrLihXT_FYkCChUtnEmD-w9Mbgl_XboHHuv9E4RqO4IpV6M1kjgIw83lXmMi-4ng96_iu8og4E9OA8"; // 🔑 Replace here

  static Future<void> sendPushNotification({
    required String token,
    required String title,
    required String body,
    String? imageUrl,
    String? clickAction,
  }) async {
    final url = Uri.parse("https://fcm.googleapis.com/fcm/send");

    final payload = {
      "to": token,
      "notification": {"title": title, "body": body, "image": imageUrl},
      "data": {
        "click_action": clickAction ?? "/home", // custom navigation
        "image": imageUrl,
      },
    };

    final headers = {
      "Content-Type": "application/json",
      "Authorization": "key=$_serverKey",
    };

    final response = await http.post(
      url,
      headers: headers,
      body: jsonEncode(payload),
    );

    if (response.statusCode == 200) {
      print("✅ Notification sent successfully");
    } else {
      print("❌ Failed to send notification: ${response.body}");
    }
  }
}
