import 'package:flutter/material.dart';

class SmoothChartPainter extends CustomPainter {
  final List<double> values;
  final double progress;

  SmoothChartPainter({required this.values, required this.progress});

  @override
  void paint(Canvas canvas, Size size) {
    final linePaint = Paint()
      ..color = const Color(0xff314CFF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;

    final fillPaint = Paint()
      ..shader = LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          const Color(0xff2F5BFF).withOpacity(0.35),
          const Color(0xff2F5BFF).withOpacity(0.0),
        ],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    final path = Path();
    final fillPath = Path();

    const maxValue = 80.0;
     final stepX = size.width / (values.length - 1);
    final leftPadding = stepX / 2;
   

    Offset? previous;

    for (int i = 0; i < values.length; i++) {
      final x = leftPadding + (i * stepX);
      final y = size.height - (values[i] / maxValue) * size.height;

      final point = Offset(x, y);

      if (i == 0) {
        path.moveTo(point.dx, point.dy);
        fillPath.moveTo(point.dx, size.height);
        fillPath.lineTo(point.dx, point.dy);
      } else {
        final midX = (previous!.dx + point.dx) / 2;

        path.quadraticBezierTo(
          previous.dx,
          previous.dy,
          midX,
          (previous.dy + point.dy) / 2,
        );

        fillPath.quadraticBezierTo(
          previous.dx,
          previous.dy,
          midX,
          (previous.dy + point.dy) / 2,
        );
      }

      previous = point;
    }

    fillPath.lineTo(size.width, size.height);
    fillPath.close();

    final metric = path.computeMetrics().first;
    final animatedLine = metric.extractPath(0, metric.length * progress);

    final fillMetric = fillPath.computeMetrics().first;
    final animatedFill = fillMetric.extractPath(
      0,
      fillMetric.length * progress,
    );

    canvas.drawPath(animatedFill, fillPaint);
    canvas.drawPath(animatedLine, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
