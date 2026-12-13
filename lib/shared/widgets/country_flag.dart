import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../../theme/atlas_colors.dart';

/// Упрощённый флаг страны, нарисованный фигурами (без картинок).
class CountryFlag extends StatelessWidget {
  const CountryFlag({super.key, required this.code, this.width = 30});

  final String code;
  final double width;

  @override
  Widget build(BuildContext context) {
    final height = width * 2 / 3;
    final radius = BorderRadius.circular(width / 10);
    return ExcludeSemantics(
      child: DecoratedBox(
        position: DecorationPosition.foreground,
        decoration: BoxDecoration(
          borderRadius: radius,
          border: Border.all(color: AtlasColors.line),
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: SizedBox(
            width: width,
            height: height,
            child: _paint(width, height),
          ),
        ),
      ),
    );
  }

  Widget _paint(double w, double h) {
    switch (code) {
      case 'JP':
        return ColoredBox(
          color: Colors.white,
          child: Center(
            child: _Disc(diameter: h * 0.6, color: const Color(0xFFBC002D)),
          ),
        );
      case 'KZ':
        return ColoredBox(
          color: const Color(0xFF00AFCA),
          child: Center(
            child: _Disc(diameter: h * 0.45, color: const Color(0xFFFEC50C)),
          ),
        );
      case 'IT':
        return const _VerticalStripes(
          colors: [Color(0xFF009246), Colors.white, Color(0xFFCE2B37)],
        );
      case 'PE':
        return const _VerticalStripes(
          colors: [Color(0xFFD91023), Colors.white, Color(0xFFD91023)],
        );
      case 'IS':
        return _NordicCross(width: w, height: h);
      case 'MA':
        return ColoredBox(
          color: const Color(0xFFC1272D),
          child: Center(
            child: CustomPaint(
              size: Size.square(h * 0.62),
              painter: const _PentagramPainter(Color(0xFF006233)),
            ),
          ),
        );
      default:
        return ColoredBox(
          color: AtlasColors.lineSoft,
          child: Center(
            child: Text(code, style: TextStyle(fontSize: h * 0.4)),
          ),
        );
    }
  }
}

class _Disc extends StatelessWidget {
  const _Disc({required this.diameter, required this.color});

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: diameter,
      child: DecoratedBox(
        decoration: BoxDecoration(color: color, shape: BoxShape.circle),
      ),
    );
  }
}

class _VerticalStripes extends StatelessWidget {
  const _VerticalStripes({required this.colors});

  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final color in colors) Expanded(child: ColoredBox(color: color)),
      ],
    );
  }
}

class _NordicCross extends StatelessWidget {
  const _NordicCross({required this.width, required this.height});

  final double width;
  final double height;

  @override
  Widget build(BuildContext context) {
    const blue = Color(0xFF02529C);
    const red = Color(0xFFDC1E35);
    final whiteBar = height * 0.28;
    final redBar = height * 0.14;
    final crossX = width * 0.28;
    return Stack(
      children: [
        const Positioned.fill(child: ColoredBox(color: blue)),
        Positioned(
          left: crossX,
          top: 0,
          bottom: 0,
          width: whiteBar,
          child: const ColoredBox(color: Colors.white),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: (height - whiteBar) / 2,
          height: whiteBar,
          child: const ColoredBox(color: Colors.white),
        ),
        Positioned(
          left: crossX + (whiteBar - redBar) / 2,
          top: 0,
          bottom: 0,
          width: redBar,
          child: const ColoredBox(color: red),
        ),
        Positioned(
          left: 0,
          right: 0,
          top: (height - redBar) / 2,
          height: redBar,
          child: const ColoredBox(color: red),
        ),
      ],
    );
  }
}

class _PentagramPainter extends CustomPainter {
  const _PentagramPainter(this.color);

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final radius = size.shortestSide / 2;
    final center = size.center(Offset.zero);
    final path = Path();
    for (var i = 0; i < 5; i++) {
      final angle = -math.pi / 2 + i * 4 * math.pi / 5;
      final point =
          center + Offset(math.cos(angle) * radius, math.sin(angle) * radius);
      if (i == 0) {
        path.moveTo(point.dx, point.dy);
      } else {
        path.lineTo(point.dx, point.dy);
      }
    }
    path.close();
    canvas.drawPath(
      path,
      Paint()
        ..color = color
        ..style = PaintingStyle.stroke
        ..strokeJoin = StrokeJoin.round
        ..strokeWidth = math.max(1.0, radius * 0.16),
    );
  }

  @override
  bool shouldRepaint(_PentagramPainter oldDelegate) =>
      oldDelegate.color != color;
}
