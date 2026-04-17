import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:nancy_fares/config.dart';

class ApiService {
  static Future<Map<String, dynamic>> login(String email, String password) async {
    final response = await http.post(
      Uri.parse(Config.login),
      headers: Config.headers,
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> signup(
    String fullName,
    String email,
    String phone,
    String password,
    String confirmPassword,
  ) async {
    final response = await http.post(
      Uri.parse(Config.signup),
      headers: Config.headers,
      body: jsonEncode({
        'full_name': fullName,
        'email': email,
        'phone': phone,
        'password': password,
        'confirm_password': confirmPassword,
      }),
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getAdvice({String? category}) async {
    String url = Config.getAdvice;
    if (category != null) {
      url += '?category=$category';
    }

    final response = await http.get(
      Uri.parse(url),
      headers: Config.headers,
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getDecision(String situation) async {
    final response = await http.post(
      Uri.parse(Config.getDecision),
      headers: Config.headers,
      body: jsonEncode({
        'situation': situation,
      }),
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getSupportMessages({String? type}) async {
    String url = Config.getSupportMessages;
    if (type != null) {
      url += '?type=$type';
    }

    final response = await http.get(
      Uri.parse(url),
      headers: Config.headers,
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> getUserProfile(int userId) async {
    final response = await http.post(
      Uri.parse(Config.getUserProfile),
      headers: Config.headers,
      body: jsonEncode({
        'user_id': userId,
      }),
    );

    return jsonDecode(response.body);
  }

  static Future<Map<String, dynamic>> updateUserProfile(
    int userId, {
    String? fullName,
    String? phone,
    String? bio,
    String? address,
    String? city,
    String? birthdate,
  }) async {
    final response = await http.post(
      Uri.parse(Config.updateUserProfile),
      headers: Config.headers,
      body: jsonEncode({
        'user_id': userId,
        'full_name': fullName,
        'phone': phone,
        'bio': bio,
        'address': address,
        'city': city,
        'birthdate': birthdate,
      }),
    );

    return jsonDecode(response.body);
  }
}
