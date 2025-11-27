import 'dart:convert';
import 'package:morning_sun_cafe/services/api.dart';
import 'package:morning_sun_cafe/utils/session.dart';

class AuthService {
  static Future<bool> login(String email, String password) async {
    final body = jsonEncode({
      "email": email, // <-- NO CAMBIARLO A "username"
      "password": password,
    });
    final response = await Api.post("login/", body);

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      await Session.saveToken(data["token"]);
      return true;
    }
    return false;
  }

  static Future<void> logout() async {
    await Session.clear();
  }
}
