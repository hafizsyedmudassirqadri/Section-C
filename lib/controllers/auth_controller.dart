import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../constants/api_constants.dart';
import 'api_controller.dart';
import 'package:booknest_exam/views/home_screen.dart';

class AuthController extends GetxController {
  final apiController = Get.find<ApiController>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final isLoading = false.obs;
  final accessToken = ''.obs;
  final user = <String, dynamic>{}.obs;

  Future<void> login() async {
    if (isLoading.value) return;

    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      Get.snackbar('Login', 'Please enter your email and password.');
      return;
    }

    isLoading.value = true;

    try {
      final response = await apiController.post(ApiConstants.login, {
        'email': email,
        'password': password,
      });

      final data = response['data'];
      if (data is! Map<String, dynamic>) {
        throw Exception('Login response is missing account details.');
      }

      final token = data['accessToken'];
      final account = data['user'];

      if (token is! String ||
          token.isEmpty ||
          account is! Map<String, dynamic>) {
        throw Exception('Login response is missing the token or user.');
      }

      accessToken.value = token;
      user.assignAll(account);
      passwordController.clear();

      Get.offAll(() => const HomeScreen());

      Get.snackbar('Success', response['message'] ?? 'Login successful.');
    } catch (e) {
      Get.snackbar(
        'Login failed',
        e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      isLoading.value = false;
    }
  }

  // Pass the signup endpoint when your backend route is confirmed.
  Future<void> signup(String endpoint) async {
    if (isLoading.value) return;

    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      Get.snackbar('Sign Up', 'Please enter your name, email, and password.');
      return;
    }

    if (password.length < 6) {
      Get.snackbar('Sign Up', 'Password must be at least 6 characters.');
      return;
    }

    if (password != confirmPasswordController.text) {
      Get.snackbar('Sign Up', 'Passwords do not match.');
      return;
    }

    isLoading.value = true;

    try {
      final response = await apiController.post(endpoint, {
        'name': name,
        'email': email,
        'password': password,
      });

      passwordController.clear();
      confirmPasswordController.clear();

      Get.snackbar('Success', response['message'] ?? 'Account created.');
    } catch (e) {
      Get.snackbar(
        'Signup failed',
        e.toString().replaceFirst('Exception: ', ''),
      );
    } finally {
      isLoading.value = false;
    }
  }

  @override
  void onClose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }
}
