import 'package:booknest_exam/views/splash_screen.dart';
import 'package:flutter/material.dart';

// Add these imports to main.dart.
// Keep your existing Flutter and SplashScreen imports.
import 'package:get/get.dart';
import 'package:booknest_exam/controllers/api_controller.dart';
import 'package:booknest_exam/controllers/auth_controller.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();

  Get.put(ApiController(), permanent: true);
  Get.put(AuthController(), permanent: true);

  runApp(const GetMaterialApp(
    debugShowCheckedModeBanner: false,
    home: SplashScreen(),
  ));
}