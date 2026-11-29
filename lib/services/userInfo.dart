import 'dart:convert';

import 'package:demo_app/Config/api_config.dart';
import 'package:http/http.dart' as http;

class Userinfo {
  static Future<Map<String, dynamic>> checkuser(String phone) async {
    final url = Uri.parse("${ApiConfig.baseUrl}/userInfo");
    final response = await http.post(
      url,
      headers: {
        "Content-Type": "application/json",
        "Accept": "application/json",
      },
      body: jsonEncode({
        "phone": phone,
      }),
    );
    return jsonDecode(response.body);
  }
}
