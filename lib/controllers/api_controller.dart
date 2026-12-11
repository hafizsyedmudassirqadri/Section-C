import 'dart:convert';

import 'package:get/get.dart';
import 'package:http/http.dart' as http;

import '../constants/api_constants.dart';

class ApiController extends GetxController {
  Future<Map<String, dynamic>> post(
    String endpoint,
    Map<String, dynamic> body,
  ) async {
    final url = Uri.parse(ApiConstants.baseUrl + endpoint);

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Accept': 'application/json',
      },
      body: jsonEncode(body),
    ).timeout(const Duration(seconds: 20));

    final data = jsonDecode(response.body);

    if (data is! Map<String, dynamic>) {
      throw Exception('Unexpected server response.');
    }

    if (response.statusCode < 200 ||
        response.statusCode >= 300 ||
        data['success'] == false) {
      throw Exception(data['message'] ?? 'Request failed.');
    }

    return data;
  }

  Future<Map<String, dynamic>> get(
  String endpoint, {
  required String token,
}) async {
  final url = Uri.parse(ApiConstants.baseUrl + endpoint);

  final response = await http.get(
    url,
    headers: {
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    },
  ).timeout(const Duration(seconds: 20));

  if (response.statusCode == 401) {
    throw Exception('Your session has expired. Please log in again.');
  }

  final result = jsonDecode(response.body);

  if (result is! Map<String, dynamic>) {
    throw Exception('Unexpected server response.');
  }

  if (response.statusCode < 200 ||
      response.statusCode >= 300 ||
      result['success'] == false) {
    throw Exception(result['message'] ?? 'Could not load profile.');
  }

  return result;
}

}