import 'package:http/http.dart' as http;

class Api {
  // IP LOCAL DE TU PC → esta funciona porque ya la probamos
  static const String baseUrl = "http://172.16.100.117:8000/api/";


  // Headers con o sin token
  static Map<String, String> headers({String? token}) {
    if (token != null) {
      return {
        "Content-Type": "application/json",
        "Authorization": "Token $token",
      };
    }
    return {"Content-Type": "application/json"};
  }

  // GET request
  static Future<http.Response> get(String endpoint, {String? token}) {
    return http.get(
      Uri.parse(baseUrl + endpoint),
      headers: headers(token: token),
    );
  }

  // POST request
  static Future<http.Response> post(String endpoint, String body, {String? token}) {
    return http.post(
      Uri.parse(baseUrl + endpoint),
      body: body,
      headers: headers(token: token),
    );
  }
}
