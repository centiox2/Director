import 'package:flutter/material.dart';

import 'dir_card.dart';

class KpiCard extends StatelessWidget {
  const KpiCard({
    super.key,
    required this.label,
    required this.value,
    required this.sub,
    required this.trend,
    required this.trendColor,
  });

  final String label;
  final String value;
  final String sub;

  /// Points in a 100 x 28 box, as in the design files.
  final List<Offset> trend;
  final Color trendColor;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return DirCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: text.bodySmall),
          const SizedBox(height: 8),
          Text(value, style: text.headlineMedium),
          const SizedBox(height: 2),
          Text(sub, style: text.bodySmall),
          const SizedBox(height: 8),
          Semantics(
            label: '$label trend',
            child: SizedBox(
              height: 28,
              width: double.infinity,
              child: CustomPaint(painter: SparklinePainter(trend, trendColor)),
            ),
          ),
        ],
      ),
    );
  }
}

class SparklinePainter extends CustomPainter {
  SparklinePainter(this.points, this.color);

  final List<Offset> points;
  final Color color;

  static const _vw = 100.0, _vh = 28.0;

  @override
  void paint(Canvas canvas, Size size) {
    if (points.length < 2) return;
    final sx = size.width / _vw, sy = size.height / _vh;
    final path = Path()..moveTo(points.first.dx * sx, points.first.dy * sy);
    for (final p in points.skip(1)) {
      path.lineTo(p.dx * sx, p.dy * sy);
    }
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.6
        ..strokeJoin = StrokeJoin.round
        ..strokeCap = StrokeCap.round,
    );
  }

  @override
  bool shouldRepaint(SparklinePainter old) => old.points != points || old.color != color;
}
