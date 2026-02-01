import 'package:flutter/material.dart';

class SoccerPlayerPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final centerY = size.height / 2;

    // Colors
    final redPaint = Paint()
      ..color = const Color(0xFFE63946)
      ..style = PaintingStyle.fill;

    final whitePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final darkBluePaint = Paint()
      ..color = const Color(0xFF1D3557)
      ..style = PaintingStyle.fill;

    final skinPaint = Paint()
      ..color = const Color(0xFFFFDBB4)
      ..style = PaintingStyle.fill;

    final strokePaint = Paint()
      ..color = const Color(0xFF1D3557)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    // Draw player body (simplified artistic representation)

    // Head
    canvas.drawCircle(Offset(centerX + 10, centerY - 80), 18, skinPaint);

    // Hair
    final hairPath = Path()
      ..moveTo(centerX - 5, centerY - 95)
      ..quadraticBezierTo(
        centerX + 10,
        centerY - 110,
        centerX + 25,
        centerY - 95,
      )
      ..quadraticBezierTo(
        centerX + 30,
        centerY - 85,
        centerX + 25,
        centerY - 80,
      )
      ..quadraticBezierTo(centerX + 10, centerY - 90, centerX - 5, centerY - 80)
      ..close();
    canvas.drawPath(hairPath, darkBluePaint);

    // Jersey (Red with white stripe)
    final jerseyPath = Path()
      ..moveTo(centerX - 15, centerY - 60)
      ..lineTo(centerX + 35, centerY - 60)
      ..lineTo(centerX + 40, centerY - 20)
      ..lineTo(centerX - 20, centerY - 10)
      ..close();
    canvas.drawPath(jerseyPath, redPaint);

    // White stripe on jersey
    final stripePath = Path()
      ..moveTo(centerX + 5, centerY - 60)
      ..lineTo(centerX + 15, centerY - 60)
      ..lineTo(centerX + 18, centerY - 15)
      ..lineTo(centerX + 2, centerY - 12)
      ..close();
    canvas.drawPath(stripePath, whitePaint);

    // Left arm (extended back)
    final leftArmPath = Path()
      ..moveTo(centerX - 15, centerY - 55)
      ..quadraticBezierTo(
        centerX - 50,
        centerY - 70,
        centerX - 70,
        centerY - 50,
      )
      ..lineTo(centerX - 65, centerY - 45)
      ..quadraticBezierTo(
        centerX - 45,
        centerY - 60,
        centerX - 15,
        centerY - 48,
      )
      ..close();
    canvas.drawPath(leftArmPath, skinPaint);

    // Right arm
    final rightArmPath = Path()
      ..moveTo(centerX + 35, centerY - 55)
      ..quadraticBezierTo(
        centerX + 60,
        centerY - 40,
        centerX + 75,
        centerY - 55,
      )
      ..lineTo(centerX + 72, centerY - 60)
      ..quadraticBezierTo(
        centerX + 55,
        centerY - 48,
        centerX + 35,
        centerY - 50,
      )
      ..close();
    canvas.drawPath(rightArmPath, skinPaint);

    // Shorts (White)
    final shortsPath = Path()
      ..moveTo(centerX - 20, centerY - 10)
      ..lineTo(centerX + 40, centerY - 20)
      ..lineTo(centerX + 50, centerY + 20)
      ..lineTo(centerX - 15, centerY + 30)
      ..close();
    canvas.drawPath(shortsPath, whitePaint);

    // Left leg (kicking leg - extended)
    final leftLegPath = Path()
      ..moveTo(centerX - 10, centerY + 25)
      ..quadraticBezierTo(
        centerX - 40,
        centerY + 60,
        centerX - 30,
        centerY + 100,
      )
      ..lineTo(centerX - 20, centerY + 100)
      ..quadraticBezierTo(centerX - 30, centerY + 65, centerX, centerY + 30)
      ..close();
    canvas.drawPath(leftLegPath, skinPaint);

    // Left sock (red)
    final leftSockPath = Path()
      ..moveTo(centerX - 32, centerY + 85)
      ..lineTo(centerX - 18, centerY + 85)
      ..lineTo(centerX - 15, centerY + 110)
      ..lineTo(centerX - 35, centerY + 110)
      ..close();
    canvas.drawPath(leftSockPath, redPaint);

    // Left shoe
    final leftShoePath = Path()
      ..moveTo(centerX - 40, centerY + 108)
      ..lineTo(centerX - 10, centerY + 108)
      ..lineTo(centerX - 8, centerY + 118)
      ..lineTo(centerX - 42, centerY + 118)
      ..close();
    canvas.drawPath(leftShoePath, darkBluePaint);

    // Right leg (standing leg)
    final rightLegPath = Path()
      ..moveTo(centerX + 35, centerY + 15)
      ..quadraticBezierTo(
        centerX + 45,
        centerY + 50,
        centerX + 40,
        centerY + 90,
      )
      ..lineTo(centerX + 50, centerY + 90)
      ..quadraticBezierTo(
        centerX + 55,
        centerY + 55,
        centerX + 48,
        centerY + 18,
      )
      ..close();
    canvas.drawPath(rightLegPath, skinPaint);

    // Right sock (red)
    final rightSockPath = Path()
      ..moveTo(centerX + 38, centerY + 75)
      ..lineTo(centerX + 52, centerY + 75)
      ..lineTo(centerX + 52, centerY + 100)
      ..lineTo(centerX + 38, centerY + 100)
      ..close();
    canvas.drawPath(rightSockPath, redPaint);

    // Right shoe
    final rightShoePath = Path()
      ..moveTo(centerX + 35, centerY + 98)
      ..lineTo(centerX + 55, centerY + 98)
      ..lineTo(centerX + 55, centerY + 108)
      ..lineTo(centerX + 35, centerY + 108)
      ..close();
    canvas.drawPath(rightShoePath, darkBluePaint);

    // Soccer ball
    canvas.drawCircle(Offset(centerX - 50, centerY + 95), 15, whitePaint);
    canvas.drawCircle(Offset(centerX - 50, centerY + 95), 15, strokePaint);

    // Ball pentagon pattern
    final ballPatternPaint = Paint()
      ..color = const Color(0xFF1D3557)
      ..style = PaintingStyle.fill;

    canvas.drawCircle(Offset(centerX - 50, centerY + 95), 6, ballPatternPaint);

    // Ground line/shadow
    final groundPaint = Paint()
      ..color = const Color(0xFF3D5A80)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final groundPath = Path()
      ..moveTo(centerX - 60, centerY + 120)
      ..quadraticBezierTo(centerX, centerY + 125, centerX + 60, centerY + 115);
    canvas.drawPath(groundPath, groundPaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
