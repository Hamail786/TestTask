import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:testtask/gen/assets.gen.dart';

class MoodView extends StatefulWidget {
  @override
  _MoodViewState createState() => _MoodViewState();
}

class _MoodViewState extends State<MoodView> {
  double _angle = -math.pi / 2; // Start at bottom for neutral position

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        alignment: Alignment.topCenter,
        children: [
          Assets.images.bg.image(),

          Expanded(
            child: SafeArea(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 15),
                    Text(
                      'Mood',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 15),
                    Text(
                      'Start your day',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      'How are you feeling at the\nMoment?',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: Colors.white,
                      ),
                    ),
                    SizedBox(height: 30),
                    Center(
                      child: SizedBox(
                        width: 200,
                        height: 200,
                        child: GestureDetector(
                          onPanUpdate: (details) {
                            setState(() {
                              final centerX = 100.0;
                              final centerY = 100.0;
                              final dx = details.localPosition.dx - centerX;
                              final dy = details.localPosition.dy - centerY;
                              _angle = math.atan2(dy, dx);
                              if (_angle < 0) _angle += 2 * math.pi;
                            });
                          },
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              // Static gradient ring
                              CustomPaint(
                                size: const Size(200, 200),
                                painter: RingPainter(),
                              ),
                              // Dynamic face that changes based on angle
                              Positioned(
                                left: 60,
                                top: 60,
                                child: _buildFace(_angle),
                              ),
                              // Dynamic thumb
                              CustomPaint(
                                size: const Size(200, 200),
                                painter: ThumbPainter(_angle),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 15),
                    Center(
                      child: Text(
                        _buildText(_angle),
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.w500,
                          color: Colors.white,
                        ),
                      ),
                    ),
                    Spacer(),
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,
                      ),
                      onPressed: () {},
                      child: SizedBox(
                        width: double.infinity,
                        child: Center(
                          child: Text(
                            'Continue',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SizedBox(height: 10),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFace(double angle) {
    String emoji;
    Color faceColor;

    // Change face "image" (emoji and color) based on thumb angle quadrants
    final normalizedAngle = (angle / (2 * math.pi));
    if (normalizedAngle < 0.25) {
      // 0 to 90 degrees: Happy
      emoji = Assets.images.calm;
      faceColor = Colors.pink[50]!;
    } else if (normalizedAngle < 0.5) {
      // 90 to 180 degrees: Kissing
      emoji = Assets.images.content;
      faceColor = Colors.purple[50]!;
    } else if (normalizedAngle < 0.75) {
      // 180 to 270 degrees: Loving
      emoji = Assets.images.peaceful;
      faceColor = Colors.orange[50]!;
    } else {
      // 270 to 360 degrees: Surprised
      emoji = Assets.images.happy;
      faceColor = Colors.green[50]!;
    }

    return SizedBox(
      width: 80,
      height: 80,

      child: Center(child: SvgPicture.asset(emoji, fit: BoxFit.scaleDown)),
    );
  }

  String _buildText(double angle) {
    String text;

    // Change face "image" (emoji and color) based on thumb angle quadrants
    final normalizedAngle = (angle / (2 * math.pi));
    if (normalizedAngle < 0.25) {
      // 0 to 90 degrees: Happy
      text = 'Calm';
    } else if (normalizedAngle < 0.5) {
      // 90 to 180 degrees: Kissing
      text = 'Content';
    } else if (normalizedAngle < 0.75) {
      // 180 to 270 degrees: Loving
      text = 'Peaceful';
    } else {
      // 270 to 360 degrees: Surprised
      text = "Happy";
    }

    return text;
  }
}

class RingPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = const Offset(100, 100);
    final radius = 100.0;

    final paint = Paint()
      ..strokeWidth = 20
      ..style = PaintingStyle.stroke
      ..shader = SweepGradient(
        startAngle: -math.pi / 2, // Start from top
        // endAngle: 2 * math.pi * 1.2, // Full sweep with overlap for smooth
        colors: const [
          Color(0xffF28DB3),
          Color(0xffC9BBEF),

          Color(0xffF99955),
          Color(0xff6EB9AD),

          // Colors.pink,
        ],
        // stops: const [0.25, 0.5, 0.75, 1.0],
      ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ThumbPainter extends CustomPainter {
  final double angle;

  ThumbPainter(this.angle);

  @override
  void paint(Canvas canvas, Size size) {
    final center = const Offset(100, 100);
    final radius = 100.0;
    final thumbPos = Offset(
      center.dx + radius * math.cos(angle),
      center.dy + radius * math.sin(angle),
    );

    // Main thumb circle
    canvas.drawCircle(thumbPos, 15, Paint()..color = Colors.white);

    // Handle protrusion (smaller circle outward)
    // final handlePos = Offset(
    //   thumbPos.dx + 8 * math.cos(angle),
    //   thumbPos.dy + 8 * math.sin(angle),
    // );
    // canvas.drawCircle(handlePos, 4, Paint()..color = Colors.white);
  }

  @override
  bool shouldRepaint(ThumbPainter oldDelegate) => oldDelegate.angle != angle;
}
