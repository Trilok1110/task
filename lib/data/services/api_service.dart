import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://128.199.98.121/admin/Api';
  static const String token = '4ccda7514adc0f13595a585205fb9761';

  Future<Map<String, dynamic>> postFormData(
      String endpoint, {
        Map<String, dynamic>? body,
      }) async {
    try {
      final uri = Uri.parse('$baseUrl$endpoint');
      final request = http.MultipartRequest('POST', uri);

      request.headers['Authorization'] = token;

      body?.forEach((key, value) {
        if (value != null) request.fields[key] = value.toString();
      });

      final response = await request.send();
      final responseBody = await response.stream.bytesToString();

      final jsonResponse = json.decode(responseBody);

      if (jsonResponse is Map &&
          jsonResponse.containsKey('st') &&
          jsonResponse['st'] != 'success') {
        throw Exception(jsonResponse['msg'] ?? 'Unknown API error');
      }

      return jsonResponse;
    } catch (e) {
      throw Exception('Network or API error: $e');
    }
  }
}
