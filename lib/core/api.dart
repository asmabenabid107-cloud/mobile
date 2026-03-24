import 'dart:convert';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:http/http.dart' as http;

import 'storage.dart';

class ApiException implements Exception {
  final int status;
  final String message;
  ApiException(this.status, this.message);

  int get statusCode => status; // compat avec ton code existant
}

class Api {
  static const String _baseFromDefine =
      String.fromEnvironment('API_BASE_URL', defaultValue: '');

  static String get baseUrl {
    if (_baseFromDefine.isNotEmpty) return _baseFromDefine;
    if (kIsWeb) return 'http://127.0.0.1:8000';
    return 'http://10.0.2.2:8000';
  }

  static Uri _u(String path) {
    final p = path.startsWith('/') ? path : '/$path';
    return Uri.parse('$baseUrl$p');
  }

  static Map<String, String> _headers({String? token}) {
    final h = <String, String>{
      'Content-Type': 'application/json',
      'Accept': 'application/json',
    };
    if (token != null && token.isNotEmpty) {
      h['Authorization'] = 'Bearer $token';
    }
    return h;
  }

  static String _extractMessage(http.Response res) {
    try {
      final data = jsonDecode(res.body);
      if (data is Map && data['detail'] != null) return data['detail'].toString();
      if (data is Map && data['message'] != null) return data['message'].toString();
      return res.body.isEmpty ? 'Erreur serveur' : res.body;
    } catch (_) {
      return res.body.isEmpty ? 'Erreur serveur' : res.body;
    }
  }

  static Future<Map<String, dynamic>> getJson(String path, {bool withAuth = true}) async {
    final token = withAuth ? await Storage.getToken() : null;
    final res = await http.get(_u(path), headers: _headers(token: token));
    if (res.statusCode >= 400) throw ApiException(res.statusCode, _extractMessage(res));

    if (res.body.isEmpty) return {};
    final decoded = jsonDecode(res.body);
    if (decoded is Map<String, dynamic>) return decoded;
    return {'data': decoded};
  }

  static Future<Map<String, dynamic>> postJson(
    String path, {
    required Map<String, dynamic> body,
    bool withAuth = true,
  }) async {
    final token = withAuth ? await Storage.getToken() : null;
    final res = await http.post(
      _u(path),
      headers: _headers(token: token),
      body: jsonEncode(body),
    );
    if (res.statusCode >= 400) throw ApiException(res.statusCode, _extractMessage(res));

    if (res.body.isEmpty) return {};
    final decoded = jsonDecode(res.body);
    if (decoded is Map<String, dynamic>) return decoded;
    return {'data': decoded};
  }
}