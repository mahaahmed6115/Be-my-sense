import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:project/splash%20screen/Onbording.dart';

class Splashscreen extends StatefulWidget {
  const Splashscreen({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _progressController;

  @override
  void initState() {
    super.initState();

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..forward();

    _progressController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        if (mounted) {
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context) => const OnboardingScreen()),
          );
        }
      }
    });
  }

  @override
  void dispose() {
    _progressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    const Color darkColor = Color(0xFF1A1A1A);

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets/images/background.jpeg', fit: BoxFit.cover),

          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const CircleAvatar(
                  radius: 85,
                  backgroundColor: Colors.transparent,
                  backgroundImage: AssetImage('assets/images/logo.jpeg'),
                ),
                const SizedBox(height: 60),

                Text(
                  'Be My Sense',
                  style: GoogleFonts.poppins(
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                    color: darkColor,
                    letterSpacing: 0.2,
                  ),
                ),
                const SizedBox(height: 10),

                Text(
                  'AI-powered accessibility for everyone',
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    color: darkColor.withOpacity(0.8),
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 60),

                SizedBox(
                  width: 260,
                  height: 6,
                  child: AnimatedBuilder(
                    animation: _progressController,
                    builder: (context, child) {
                      return ClipRRect(
                        borderRadius: BorderRadius.circular(10),
                        child: LinearProgressIndicator(
                          value: _progressController.value,
                          backgroundColor: Colors.black.withOpacity(0.05),
                          color: darkColor,
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
