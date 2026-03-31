import 'package:flutter/material.dart';
import 'dart:async';
import '../main.dart'; // We import this to access the MainNavigation widget

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    // This timer waits for 3 seconds, then pushes the MainNavigation screen
    Timer(const Duration(seconds: 7), () {
      Navigator.pushReplacement(
        context,
        // Using PageRouteBuilder for a smooth fade-in transition
        PageRouteBuilder(
          pageBuilder: (context, animation, secondaryAnimation) =>
              const MainNavigation(),
          transitionsBuilder: (context, animation, secondaryAnimation, child) {
            return FadeTransition(opacity: animation, child: child);
          },
          transitionDuration: const Duration(milliseconds: 800),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212), // Deep pitch black
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // The Logo Text
            const Text(
              "BLAST",
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.w900,
                color: Colors.white,
                letterSpacing: 12.0,
              ),
            ),
            const SizedBox(height: 5),
            // The Nana thematic subtext
            const Text(
              "ROOM 707",
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Color(0xFF8B0000), // Blood red
                letterSpacing: 6.0,
              ),
            ),
            const SizedBox(height: 60),
            // The Loading Indicator
            const SizedBox(
              width: 30,
              height: 30,
              child: CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(
                  Color(0xFF8B0000),
                ), // Blood red spinner
                strokeWidth: 2.5,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
