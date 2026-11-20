import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Signincontroller extends GetxController {
  final GlobalKey<FormState> formKey = GlobalKey<FormState>();
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();

  static String get baseUrl =>
      dotenv.env['BASE_URL'] ?? 'http://10.0.2.2:8000/api';

  var isLoading = false.obs;

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  Future<void> login() async {
    debugPrint('BASE URL: $baseUrl');
    debugPrint('LOGIN URL: $baseUrl/auth/login');
    // 1. Form validate karein
    if (!formKey.currentState!.validate()) {
      return;
    }

    isLoading.value = true;
    try {
      final http.Response response = await http.post(
        Uri.parse('$baseUrl/auth/login'),
        headers: {
          'Content-Type': 'application/json',
          'Accept': 'application/json',
        },
        body: jsonEncode({
          "email": emailController.text.trim().toLowerCase(),
          "password": passwordController.text.trim(),
        }),
      );

      if (response.statusCode == 200) {
        debugPrint('Login Success!');
        debugPrint('Full Response: ${response.body}');

        final decodedData = jsonDecode(response.body);
        debugPrint('Access Token: ${decodedData['token']['access_token']}');
        debugPrint('Refresh Token: ${decodedData['token']['refresh_token']}');
      } else {
        debugPrint('Failed (${response.statusCode}): ${response.body}');
      }
    } catch (e) {
      debugPrint('Error: $e');
    } finally {
      isLoading.value = false;
    }
  }
}
