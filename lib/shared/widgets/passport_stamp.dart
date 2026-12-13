import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/atlas_colors.dart';
import '../../theme/atlas_text.dart';

/// Круглый штамп страны: сплошное кольцо, пунктир внутри, код по центру.
class PassportStamp extends StatelessWidget {
  const PassportStamp({
    super.key,
    required this.code,
    this.color = AtlasColors.accent,
    this.top,
    this.bottom,
    this.size = 96,
    this.angleDegrees = 0,
    this.locked = false,
  });

  final String code;
  final Color color;
  final String? top;
  final String? bottom;
  final double size;
  final double angleDegrees;

  /// Страна ещё не пройдена: серый пунктирный круг.
  final bool locked;

  @override
  Widget build(BuildContext context) {
    if (locked) {
      return ExcludeSemantics(
        child: CustomPaint(
          painter: const DashedCirclePainter(
            color: AtlasColors.lockedStamp,
            strokeWidth: 1.5,
          ),
          child: SizedBox.square(
            dimension: size,
            child: Center(
              child: Text(
                code,
                style: AtlasText.display(size * 0.23, color: AtlasColors.faint),
              ),
            ),
          ),
        ),
      );
    }

    final inner = size * 0.84;
    return ExcludeSemantics(
      child: Transform.rotate(
        angle: angleDegrees * math.pi / 180,
        child: Container(
          width: size,
          height: size,
          alignment: Alignment.center,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: color, width: math.max(2.0, size / 40)),
          ),
          child: CustomPaint(
            painter: DashedCirclePainter(color: color, strokeWidth: 1.5),
            child: SizedBox.square(
              dimension: inner,
              child: Padding(
                padding: EdgeInsets.all(inner * 0.12),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      if (top != null)
                        Text(
                          top!,
                          style: AtlasText.monoSized(
                            size * 0.065,
                            color: color,
                            letterSpacing: 1.5,
                          ),
                        ),
                      Text(
                        code,
                        style: AtlasText.display(
                          size * 0.27,
                          weight: FontWeight.w700,
                          color: color,
                          letterSpacing: -1,
                        ),
                      ),
                      if (bottom != null)
                        Text(
                          bottom!,
                          style: AtlasText.monoSized(
                            size * 0.065,
                            color: color,
                            letterSpacing: 1.5,
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class DashedCirclePainter extends CustomPainter {
  const DashedCirclePainter({
    required this.color,
    this.strokeWidth = 1.5,
    this.dashes = 32,
  });

  final Color color;
  final double strokeWidth;
  final int dashes;

  @override
  void paint(Canvas canvas, Size size) {
    final rect = (Offset.zero & size).deflate(strokeWidth / 2);
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth;
    final sweep = 2 * math.pi / dashes;
    for (var i = 0; i < dashes; i++) {
      canvas.drawArc(rect, i * sweep, sweep * 0.55, false, paint);
    }
  }

  @override
  bool shouldRepaint(DashedCirclePainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.strokeWidth != strokeWidth ||
      oldDelegate.dashes != dashes;
}

/// «12 · 2026» — подпись даты на штампе.
String stampDateLabel(DateTime date) =>
    '${date.month.toString().padLeft(2, '0')} · ${date.year}';
