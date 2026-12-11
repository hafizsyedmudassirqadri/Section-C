import 'package:booknest_exam/constants/image_constants.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:google_fonts/google_fonts.dart';

import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final assetName = ImagesConstants.splashScreenImage;

  @override
  void initState() {
    super.initState();
    navigateToLogin();
  }

  Future<void> navigateToLogin() async {
    await Future.delayed(const Duration(seconds: 3));

    if (!mounted) return;

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final screenheight = MediaQuery.of(context).size.height;
    final screenwidth = MediaQuery.of(context).size.width;

    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              assetName,
              semanticsLabel: 'BookNest logo',
              width: screenwidth * 0.12,
              height: screenwidth * 0.12,
            ),
            SizedBox(height: screenheight * 0.02),
            Text.rich(
              TextSpan(
                text: 'Book',
                style: GoogleFonts.dmMono(
                  fontWeight: FontWeight.bold,
                  fontSize: screenwidth * 0.06,
                  color: const Color(0xFF1C1B2E),
                ),
                children: const [
                  TextSpan(
                    text: 'Nest',
                    style: TextStyle(color: Color(0xFF6554C0)),
                  ),
                ],
              ),
            ),
            SizedBox(height: screenheight * 0.02),
            Text(
              'Discover Your Next Read',
              style: GoogleFonts.dmMono(
                fontWeight: FontWeight.bold,
                fontSize: screenwidth * 0.03,
                color: const Color(0xFF737386),
              ),
            ),
            SizedBox(height: screenheight * 0.03),
            SizedBox(
              width: screenwidth * 0.06,
              height: screenwidth * 0.06,
              child: const CircularProgressIndicator(
                color: Color(0xFF6554C0),
                strokeWidth: 3,
                semanticsLabel: 'Loading BookNest',
              ),
            ),
          ],
        ),
      ),
    );
  }
}