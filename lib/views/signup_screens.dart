import 'package:booknest_exam/views/login_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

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
                        style: inputStyle,
                        obscureText: true,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.next,
                        decoration: fieldDecoration.copyWith(
                          hintText: 'At least 6 characters',
                          prefixIcon: Icon(
                            Icons.lock_outline,
                            size: screenwidth * 0.05,
                          ),
                          suffixIcon: Icon(
                            Icons.visibility_outlined,
                            size: screenwidth * 0.05,
                          ),
                        ),
                      ),
                      SizedBox(height: screenheight * 0.018),

                      // Confirm password
                      Text('Confirm password', style: labelStyle),
                      SizedBox(height: screenheight * 0.007),
                      TextField(
                        style: inputStyle,
                        obscureText: true,
                        autocorrect: false,
                        enableSuggestions: false,
                        textInputAction: TextInputAction.done,
                        decoration: fieldDecoration.copyWith(
                          hintText: 'Re-enter your password',
                          prefixIcon: Icon(
                            Icons.lock_outline,
                            size: screenwidth * 0.05,
                          ),
                          suffixIcon: Icon(
                            Icons.visibility_outlined,
                            size: screenwidth * 0.05,
                          ),
                        ),
                      ),
                      SizedBox(height: screenheight * 0.032),

                      // Sign Up button
                      Container(
                        width: double.infinity,
                        height: screenwidth * 0.135,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: const Color(0xFF6554C0),
                          borderRadius: BorderRadius.circular(10),
                        ),
                        child: Text(
                          'Sign Up',
                          style: GoogleFonts.poppins(
                            fontSize: screenwidth * 0.042,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              // Login footer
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
                    SizedBox(width: screenwidth * 0.012),
                    TextButton(
                      onPressed: () {
                        Navigator.pushReplacement(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const LoginScreen(),
                          ),
                        );
                      },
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
