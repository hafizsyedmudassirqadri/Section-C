import 'package:booknest_exam/constants/image_constants.dart';
import 'package:booknest_exam/controllers/auth_controller.dart';
import 'package:booknest_exam/views/signup_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  // Register ApiController and AuthController once in main.dart.
  final authController = Get.find<AuthController>();

  bool hidePassword = true;
  bool rememberMe = true;

  Future<void> login() async {
    FocusScope.of(context).unfocus();
    await authController.login();
  }

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final screenheight = MediaQuery.of(context).size.height;

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Color(0xFFE5E3EB)),
    );

    final fieldDecoration = InputDecoration(
      filled: true,
      fillColor: Colors.white,
      hintStyle: const TextStyle(fontSize: 14, color: Colors.black54),
      contentPadding: EdgeInsets.symmetric(vertical: screenwidth * 0.04),
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: Color(0xFF6554C0), width: 1.5),
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF9F8FD),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenwidth * 0.045),
          child: Column(
            children: [
              Expanded(
                child: ListView(
                  padding: EdgeInsets.only(
                    top: screenheight * 0.05,
                    bottom: 20,
                  ),
                  children: [
                    Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        width: screenwidth * 0.16,
                        height: screenwidth * 0.16,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFF6554C0),
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: SvgPicture.asset(
                          ImagesConstants.splashScreenImage,
                          semanticsLabel: 'BookNest logo',
                          width: screenwidth * 0.1,
                          height: screenwidth * 0.1,
                        ),
                      ),
                    ),
                    SizedBox(height: screenheight * 0.028),

                    Text(
                      'Welcome back',
                      style: TextStyle(
                        fontSize: screenwidth * 0.065,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF201D30),
                      ),
                    ),
                    const Text(
                      'Log in to continue discovering books',
                      style: TextStyle(fontSize: 14, color: Colors.black54),
                    ),
                    SizedBox(height: screenheight * 0.035),

                    // Email
                    const Text('Email'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: authController.emailController,
                      keyboardType: TextInputType.emailAddress,
                      textInputAction: TextInputAction.next,
                      autocorrect: false,
                      decoration: fieldDecoration.copyWith(
                        hintText: 'Enter your email',
                        prefixIcon: const Icon(
                          Icons.mail_outline,
                          size: 20,
                          color: Colors.black54,
                        ),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Password
                    const Text('Password'),
                    const SizedBox(height: 8),
                    TextField(
                      controller: authController.passwordController,
                      obscureText: hidePassword,
                      autocorrect: false,
                      enableSuggestions: false,
                      textInputAction: TextInputAction.done,
                      onSubmitted: (_) => login(),
                      decoration: fieldDecoration.copyWith(
                        hintText: 'Enter your password',
                        prefixIcon: const Icon(
                          Icons.lock_outline,
                          size: 20,
                          color: Colors.black54,
                        ),
                        suffixIcon: IconButton(
                          tooltip: hidePassword
                              ? 'Show password'
                              : 'Hide password',
                          icon: Icon(
                            hidePassword
                                ? Icons.visibility_outlined
                                : Icons.visibility_off_outlined,
                            size: 20,
                            color: Colors.black54,
                          ),
                          onPressed: () {
                            setState(() {
                              hidePassword = !hidePassword;
                            });
                          },
                        ),
                      ),
                    ),

                    // Remember Me currently applies only to this screen.
                    Row(
                      children: [
                        SizedBox(
                          width: 24,
                          child: Checkbox(
                            value: rememberMe,
                            activeColor: const Color(0xFF6554C0),
                            semanticLabel: 'Remember Me',
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(4),
                            ),
                            onChanged: (value) {
                              setState(() {
                                rememberMe = value ?? false;
                              });
                            },
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text('Remember Me'),
                      ],
                    ),
                    const SizedBox(height: 12),

                    // Login
                    Obx(
                      () => ElevatedButton(
                        onPressed: authController.isLoading.value
                            ? null
                            : login,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF6554C0),
                          disabledBackgroundColor: const Color(0xFF6554C0),
                          foregroundColor: Colors.white,
                          minimumSize: const Size(0, 52),
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                        child: authController.isLoading.value
                            ? const SizedBox(
                                width: 20,
                                height: 20,
                                child: CircularProgressIndicator(
                                  color: Colors.white,
                                  strokeWidth: 2,
                                  semanticsLabel: 'Logging in',
                                ),
                              )
                            : const Text(
                                'Login',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                      ),
                    ),
                  ],
                ),
              ),

              // Sign Up
              Padding(
                padding: EdgeInsets.only(bottom: screenheight * 0.02),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Text(
                      "Don't have an account?",
                      style: TextStyle(fontSize: 13, color: Colors.black54),
                    ),
                    TextButton(
                      onPressed: () {
                        Get.to(() => const SignUpScreen());
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xFF6554C0),
                        padding: const EdgeInsets.symmetric(horizontal: 4),
                      ),
                      child: const Text(
                        'Sign Up',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
