import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/splash_controller.dart';
import 'widgets/soccer_player_painter.dart';

class SplashView extends GetView<SplashController> {
  const SplashView({super.key});

  @override
  Widget build(BuildContext context) {
    // Initialize controller
    Get.find<SplashController>();

    return Scaffold(
      backgroundColor: const Color(0xFF0D1B3E), // Dark navy blue
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // Soccer Player Illustration
              SizedBox(
                width: 250,
                height: 300,
                child: CustomPaint(painter: SoccerPlayerPainter()),
              ),
              const SizedBox(height: 20),
              // App Title
              const Text(
                'Mini Soccer Venue',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.w500,
                  letterSpacing: 1.2,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
