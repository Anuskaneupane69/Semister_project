
import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:semester_project/pages/signup_page.dart';
import 'package:semester_project/pages/onboarding_page.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  static const darkBlue = Color(0xFF101D42);
  static const blue = Color(0xFF2454A6);
  static const muted = Color(0xFF536174);

  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer(const Duration(seconds: 2), () {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const OnboardingPage()),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6FAFC),

      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              // APP LOGO

              Image.asset(
                'assets/images/Applogo.png',
                height: 400,
                width: 400,
                fit: BoxFit.contain,
              ),

              const SizedBox(height: 28),

              // APP NAME

              const Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: 'Saman',
                      style: TextStyle(
                        color: darkBlue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    TextSpan(
                      text: 'hub',
                      style: TextStyle(
                        color: blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                style: TextStyle(
                  fontSize: 58,
                  letterSpacing: -2,
                ),
              ),

              const SizedBox(height: 12),

              // TAGLINE

              const Text(
                'Rent gear near you.',

                style: TextStyle(
                  fontSize: 22,
                  color: muted,
                  fontWeight: FontWeight.w400,
                ),
              ),

            ],
          ),
        ),
      ),
    );
  }
}
