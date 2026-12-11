import 'package:booknest_exam/constants/api_constants.dart';
import 'package:booknest_exam/controllers/auth_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final authController = Get.find<AuthController>();

  bool hidePassword = true;
  bool hideConfirmPassword = true;

  Future<void> signup() async {
    FocusScope.of(context).unfocus();
    await authController.signup(ApiConstants.signup);
  }

  @override
  Widget build(BuildContext context) {
    final screenwidth = MediaQuery.of(context).size.width;
    final screenheight = MediaQuery.of(context).size.height;

    final labelStyle = GoogleFonts.poppins(
      fontSize: screenwidth * 0.034,
      fontWeight: FontWeight.w500,
      color: const Color(0xFF1C1B2E),
    );

    final inputStyle = GoogleFonts.poppins(
      fontSize: screenwidth * 0.037,
      color: const Color(0xFF1C1B2E),
    );

    final border = OutlineInputBorder(
      borderRadius: BorderRadius.circular(10),
      borderSide: const BorderSide(color: Color(0xFFE8E7ED)),
    );

    final fieldDecoration = InputDecoration(
      filled: true,
      fillColor: Colors.white,
      isDense: true,
      hintStyle: inputStyle.copyWith(color: const Color(0xFF737386)),
      prefixIconColor: Colors.black54,
      suffixIconColor: Colors.black54,
      contentPadding: EdgeInsets.symmetric(vertical: screenwidth * 0.04),
      border: border,
      enabledBorder: border,
      focusedBorder: border.copyWith(
        borderSide: const BorderSide(color: Color(0xFF6554C0), width: 1.5),
      ),
    );

    return Scaffold(
      backgroundColor: const Color(0xFFF9F8FD),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenwidth * 0.05),
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: screenheight * 0.10),
                      Text(
                        'Create account',
                        style: GoogleFonts.poppins(
                          fontSize: screenwidth * 0.06,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF1C1B2E),
                        ),
                      ),
                      SizedBox(height: screenheight * 0.004),
                      Text(
                        'Join BookNest and save the books you love.',
                        style: GoogleFonts.poppins(
                          fontSize: screenwidth * 0.033,
                          color: const Color(0xFF737386),
                        ),
                      ),
                      SizedBox(height: screenheight * 0.03),

                      // Full name
                      Text('Full name', style: labelStyle),
                      SizedBox(height: screenheight * 0.007),
                      TextField(
                        controller: authController.nameController,
                        style: inputStyle,
                        keyboardType: TextInputType.name,
                        textCapitalization: TextCapitalization.words,
                        textInputAction: TextInputAction.next,
                        decoration: fieldDecoration.copyWith(
                          hintText: 'Enter your full name',
                          prefixIcon: Icon(
                            Icons.person_outline,
                            size: screenwidth * 0.05,
                          ),
                        ),
                      ),
                      SizedBox(height: screenheight * 0.018),

                      // Email
                      Text('Email', style: labelStyle),
                      SizedBox(height: screenheight * 0.007),
                      TextField(
                        controller: authController.emailController,
                        style: inputStyle,
                        keyboardType: TextInputType.emailAddress,
                        textInputAction: TextInputAction.next,
                        autocorrect: false,
                        decoration: fieldDecoration.copyWith(
                          hintText: 'Enter your email',
                          prefixIcon: Icon(
                            Icons.mail_outline,
                            size: screenwidth * 0.05,
                          ),
                        ),
                      ),
                      SizedBox(height: screenheight * 0.018),

                      // Password
                      Text('Password', style: labelStyle),
                      SizedBox(height: screenheight * 0.007),
                      TextField(
                        controller: authController.passwordController,
                        style: inputStyle,
                        obscureText: hidePassword,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        decoration: fieldDecoration.copyWith(
                          hintText: 'At least 6 characters',
                          prefixIcon: Icon(
                            Icons.lock_outline,
                            size: screenwidth * 0.05,
                          ),
                          suffixIcon: IconButton(
                            tooltip: hidePassword
                                ? 'Show password'
                                : 'Hide password',
                            icon: Icon(
                              hidePassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: screenwidth * 0.05,
                            ),
                            onPressed: () {
                              setState(() {
                                hidePassword = !hidePassword;
                              });
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: screenheight * 0.018),

                      // Confirm password
                      Text('Confirm password', style: labelStyle),
                      SizedBox(height: screenheight * 0.007),
                      TextField(
                        controller: authController.confirmPasswordController,
                        style: inputStyle,
                        obscureText: hideConfirmPassword,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.done,
                        onSubmitted: (_) => signup(),
                        decoration: fieldDecoration.copyWith(
                          hintText: 'Re-enter your password',
                          prefixIcon: Icon(
                            Icons.lock_outline,
                            size: screenwidth * 0.05,
                          ),
                          suffixIcon: IconButton(
                            tooltip: hideConfirmPassword
                                ? 'Show confirm password'
                                : 'Hide confirm password',
                            icon: Icon(
                              hideConfirmPassword
                                  ? Icons.visibility_outlined
                                  : Icons.visibility_off_outlined,
                              size: screenwidth * 0.05,
                            ),
                            onPressed: () {
                              setState(() {
                                hideConfirmPassword = !hideConfirmPassword;
                              });
                            },
                          ),
                        ),
                      ),
                      SizedBox(height: screenheight * 0.032),

                      // Sign Up
                      SizedBox(
                        width: double.infinity,
                        height: screenwidth * 0.135,
                        child: Obx(
                          () => ElevatedButton(
                            onPressed:
                                authController.isLoading.value ? null : signup,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF6554C0),
                              disabledBackgroundColor: const Color(0xFF6554C0),
                              foregroundColor: Colors.white,
                              elevation: 0,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                            ),
                            child: authController.isLoading.value
                                ? const SizedBox(
                                    width: 20,
                                    height: 20,
                                    child: CircularProgressIndicator(
                                      color: Colors.white,
                                      strokeWidth: 2,
                                      semanticsLabel: 'Creating account',
                                    ),
                                  )
                                : Text(
                                    'Sign Up',
                                    style: GoogleFonts.poppins(
                                      fontSize: screenwidth * 0.042,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Return to the LoginScreen that opened this screen.
              Padding(
                padding: EdgeInsets.symmetric(vertical: screenheight * 0.035),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      'Already have an account?',
                      style: GoogleFonts.poppins(
                        fontSize: screenwidth * 0.033,
                        color: const Color(0xFF737386),
                      ),
                    ),
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(
                        'Login',
                        style: GoogleFonts.poppins(
                          fontSize: screenwidth * 0.033,
                          fontWeight: FontWeight.w600,
                          color: const Color(0xFF6554C0),
                        ),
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