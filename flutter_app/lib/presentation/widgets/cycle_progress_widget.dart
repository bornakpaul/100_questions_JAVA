import 'package:flutter/material.dart';
import 'dart:math';

class CycleProgressWidget extends StatelessWidget {
  final int day;
  final String phase;
  final String fertility;
  final int periodIn;

  const CycleProgressWidget({
    Key? key,
    required this.day,
    required this.phase,
    required this.fertility,
    required this.periodIn,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        children: [
          SizedBox(
            width: 250,
            height: 250,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 250,
                  height: 250,
                  child: CustomPaint(
                    painter: _CyclePainter(),
                  ),
                ),
                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'DAY',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 12,
                        letterSpacing: 1.5,
                      ),
                    ),
                    Text(
                      '$day',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 64,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                      decoration: BoxDecoration(
                        color: Color(0xFF1E3A2F),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        phase.toUpperCase(),
                        style: TextStyle(
                          color: Color(0xFF4CAF50),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          SizedBox(height: 24),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildInfoItem('FERTILITY', fertility, Color(0xFF4CAF50)),
              Container(height: 20, width: 1, color: Colors.white24, margin: EdgeInsets.symmetric(horizontal: 24)),
              _buildInfoItem('PERIOD IN', '$periodIn Days', Colors.white),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, Color valueColor) {
    return Column(
      children: [
        Text(
          label,
          style: TextStyle(
            color: Colors.white54,
            fontSize: 12,
            letterSpacing: 1.0,
          ),
        ),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            color: valueColor,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _CyclePainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = size.width / 2 - 10;

    // Background Arc (Dark Grey)
    final bgPaint = Paint()
      ..color = Color(0xFF2C2C2E)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi * 0.8,
      pi * 1.4,
      false,
      bgPaint,
    );

    // Active Arc (Green)
    final activePaint = Paint()
      ..color = Color(0xFF4CAF50)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 20
      ..strokeCap = StrokeCap.round;

    // Draw segment representing progress
    canvas.drawArc(
      Rect.fromCircle(center: center, radius: radius),
      pi * 0.8, // Start
      pi * 0.6, // Progress length (mocked)
      false,
      activePaint,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
