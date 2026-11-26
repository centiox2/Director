import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../core/theme/tokens.dart';
import 'today_mock.dart';

/// 14-day cash flow: accent area + line for cash in, dashed grey line for out.
class CashFlowChart extends StatelessWidget {
  const CashFlowChart({super.key});

  @override
  Widget build(BuildContext context) {
    final t = context.tokens;
    return Semantics(
      label: 'Cash in rising, cash out steady over 14 days',
      child: SizedBox(
        height: 190,
        width: double.infinity,
        child: CustomPaint(
          painter: _CashFlowPainter(
            cashIn: cashIn14,
            cashOut: cashOut14,
            accent: t.accent,
            grid: t.divider,
            outColor: t.mutedDim,
          ),
        ),
      ),
    );
  }
}

class _CashFlowPainter extends CustomPainter {
  _CashFlowPainter({
    required this.cashIn,
    required this.cashOut,
    required this.accent,
    required this.grid,
    required this.outColor,
  });

  final List<Offset> cashIn;
  final List<Offset> cashOut;
  final Color accent;
  final Color grid;
  final Color outColor;

  static const _vw = 700.0, _vh = 180.0;

  @override
  void paint(Canvas canvas, Size size) {
    final sx = size.width / _vw, sy = size.height / _vh;
    Offset s(Offset o) => Offset(o.dx * sx, o.dy * sy);

    final gridPaint = Paint()
      ..color = grid
      ..strokeWidth = 1;
    for (final y in const [20.0, 65.0, 110.0, 155.0]) {
      canvas.drawLine(Offset(0, y * sy), Offset(size.width, y * sy), gridPaint);
    }

    final inPts = cashIn.map(s).toList();
    final line = Path()..moveTo(inPts.first.dx, inPts.first.dy);
    for (final p in inPts.skip(1)) {
      line.lineTo(p.dx, p.dy);
    }

    final area = Path.from(line)
      ..lineTo(inPts.last.dx, size.height)
      ..lineTo(0, size.height)
      ..close();
    canvas.drawPath(
      area,
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [accent.withValues(alpha: 0.35), accent.withValues(alpha: 0)],
        ).createShader(Offset.zero & size),
    );

    canvas.drawPath(
      line,
      Paint()
        ..color = accent
        ..style = PaintingStyle.stroke
        ..strokeWidth = 2
        ..strokeJoin = StrokeJoin.round,
    );

    final outPts = cashOut.map(s).toList();
    final outPath = Path()..moveTo(outPts.first.dx, outPts.first.dy);
    for (final p in outPts.skip(1)) {
      outPath.lineTo(p.dx, p.dy);
    }
    _dashed(
      canvas,
      outPath,
      Paint()
        ..color = outColor
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.5,
      4,
      4,
    );
  }

  void _dashed(Canvas canvas, Path path, Paint paint, double dash, double gap) {
    for (final metric in path.computeMetrics()) {
      var d = 0.0;
      while (d < metric.length) {
        final end = math.min(d + dash, metric.length);
        canvas.drawPath(metric.extractPath(d, end), paint);
        d += dash + gap;
      }
    }
  }

  @override
  bool shouldRepaint(_CashFlowPainter old) =>
      old.cashIn != cashIn ||
      old.cashOut != cashOut ||
      old.accent != accent ||
      old.grid != grid ||
      old.outColor != outColor;
}
