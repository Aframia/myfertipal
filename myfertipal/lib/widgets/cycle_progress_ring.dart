import 'dart:math' as math;
import 'package:flutter/material.dart';
import '../theme/app_colors.dart';

/// A circular progress ring showing the current cycle day out of the
/// total cycle length, with a dot marker at the current position.
///
/// Uses [CustomPainter] directly (no external chart dependency) so this
/// widget is fully self-contained and dependency-free.
class CycleProgressRing extends StatelessWidget {
  final int currentDay;
  final int totalDays;
  final double size;

  const CycleProgressRing({
    super.key,
    required this.currentDay,
    required this.totalDays,
    this.size = 200,
  });

  double get _progress =>
      totalDays == 0 ? 0 : (currentDay / totalDays).clamp(0.0, 1.0);

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: size,
      height: size,
      child: CustomPaint(
        painter: _RingPainter(progress: _progress),
        child: Center(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text(
                'Cycle Day',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.primary,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '$currentDay',
                style: const TextStyle(
                  fontSize: 48,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'of $totalDays',
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.textSecondary,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RingPainter extends CustomPainter {
  final double progress;
  static const double strokeWidth = 14;

  _RingPainter({required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (math.min(size.width, size.height) - strokeWidth) / 2;

    // Background track
    final trackPaint = Paint()
      ..color = AppColors.trackBackground
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;
    canvas.drawCircle(center, radius, trackPaint);

    // Progress arc, starting at 12 o'clock, gradient light -> dark green
    final sweepAngle = 2 * math.pi * progress;
    const startAngle = -math.pi / 2;

    final rect = Rect.fromCircle(center: center, radius: radius);
    final progressPaint = Paint()
      ..shader = SweepGradient(
        startAngle: 0,
        endAngle: sweepAngle == 0 ? 0.001 : sweepAngle,
        transform: GradientRotation(startAngle),
        colors: AppColors.ringGradient,
      ).createShader(rect)
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(rect, startAngle, sweepAngle, false, progressPaint);

    // Dot marker at the end of the progress arc
    if (progress > 0) {
      final dotAngle = startAngle + sweepAngle;
      final dotCenter = Offset(
        center.dx + radius * math.cos(dotAngle),
        center.dy + radius * math.sin(dotAngle),
      );
      final dotPaint = Paint()..color = AppColors.primaryDark;
      canvas.drawCircle(dotCenter, strokeWidth / 2 + 2, dotPaint);
      final dotBorderPaint = Paint()
        ..color = Colors.white
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2.5;
      canvas.drawCircle(dotCenter, strokeWidth / 2 + 2, dotBorderPaint);
    }
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) =>
      oldDelegate.progress != progress;
}