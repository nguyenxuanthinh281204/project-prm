import 'dart:convert';
import 'package:http/http.dart' as http;
import 'api_constants.dart';

class ApiClient {
  static Map<String, String> get _headers => {
        'Content-Type': 'application/json',
      };

  static Uri _getUri(String path, [Map<String, String>? queryParams]) {
    final base = ApiConstants.baseUrl;
    // Strip trailing slash if present
    final normalizedBase = base.endsWith('/') ? base.substring(0, base.length - 1) : base;
    final normalizedPath = path.startsWith('/') ? path : '/$path';
    final urlStr = '$normalizedBase$normalizedPath';
    final uri = Uri.parse(urlStr);
    if (queryParams != null && queryParams.isNotEmpty) {
      return uri.replace(queryParameters: queryParams);
    }
    return uri;
  }

  static dynamic _handleResponse(http.Response response) {
    final body = response.body;
    if (response.statusCode >= 200 && response.statusCode < 300) {
      if (body.isEmpty) return null;
      return jsonDecode(body);
    } else {
      String errorMessage = 'Error ${response.statusCode}: ${response.reasonPhrase}';
      try {
        final decoded = jsonDecode(body);
        if (decoded is Map && decoded.containsKey('message')) {
          errorMessage = decoded['message'];
        } else if (decoded is String) {
          errorMessage = decoded;
        }
      } catch (_) {
        if (body.isNotEmpty) {
          errorMessage = body;
        }
      }
      throw Exception(errorMessage);
    }
  }

  static Future<dynamic> get(String path, {Map<String, String>? queryParams}) async {
    final uri = _getUri(path, queryParams);
    final response = await http.get(uri, headers: _headers);
    return _handleResponse(response);
  }

  static Future<dynamic> post(String path, {dynamic body, Map<String, String>? queryParams}) async {
    final uri = _getUri(path, queryParams);
    final response = await http.post(
      uri,
      headers: _headers,
      body: body != null ? jsonEncode(body) : null,
    );
    return _handleResponse(response);
  }

  static Future<dynamic> put(String path, {dynamic body, Map<String, String>? queryParams}) async {
    final uri = _getUri(path, queryParams);
    final response = await http.put(
      uri,
      headers: _headers,
      body: body != null ? jsonEncode(body) : null,
    );
    return _handleResponse(response);
  }

  static Future<dynamic> patch(String path, {dynamic body, Map<String, String>? queryParams}) async {
    final uri = _getUri(path, queryParams);
    final response = await http.patch(
      uri,
      headers: _headers,
      body: body != null ? jsonEncode(body) : null,
    );
    return _handleResponse(response);
  }

  static Future<dynamic> delete(String path, {Map<String, String>? queryParams}) async {
    final uri = _getUri(path, queryParams);
    final response = await http.delete(uri, headers: _headers);
    return _handleResponse(response);
  }
}
