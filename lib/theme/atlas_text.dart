import 'package:flutter/material.dart';

import 'atlas_colors.dart';

abstract final class AtlasFonts {
  static const String display = 'Unbounded';
  static const String body = 'Onest';
  static const String mono = 'JetBrainsMono';
}

/// Шрифты вариативные, поэтому вес задаётся и через [FontWeight],
/// и через ось `wght`. Не меняйте вес через `copyWith(fontWeight: …)` —
/// создайте новый стиль через [AtlasText.display] / [AtlasText.bodySized].
TextStyle _style(
  String family,
  double size,
  FontWeight weight, {
  double? lineHeight,
  double letterSpacing = 0,
  Color color = AtlasColors.ink,
}) {
  return TextStyle(
    fontFamily: family,
    fontSize: size,
    fontWeight: weight,
    fontVariations: <FontVariation>[
      FontVariation.weight(weight.value.toDouble()),
    ],
    height: lineHeight == null ? null : lineHeight / size,
    letterSpacing: letterSpacing,
    color: color,
  );
}

abstract final class AtlasText {
  static TextStyle display(
    double size, {
    FontWeight weight = FontWeight.w600,
    Color color = AtlasColors.ink,
    double letterSpacing = 0,
    double? lineHeight,
  }) =>
      _style(
        AtlasFonts.display,
        size,
        weight,
        color: color,
        letterSpacing: letterSpacing,
        lineHeight: lineHeight,
      );

  static TextStyle bodySized(
    double size, {
    FontWeight weight = FontWeight.w400,
    Color color = AtlasColors.ink,
    double? lineHeight,
  }) =>
      _style(AtlasFonts.body, size, weight, color: color, lineHeight: lineHeight);

  static TextStyle monoSized(
    double size, {
    Color color = AtlasColors.muted,
    double letterSpacing = 1,
  }) =>
      _style(
        AtlasFonts.mono,
        size,
        FontWeight.w500,
        color: color,
        letterSpacing: letterSpacing,
      );

  static final TextStyle wordmark =
      display(18, weight: FontWeight.w700, letterSpacing: -0.5);
  static final TextStyle hero = display(112,
      weight: FontWeight.w700, letterSpacing: -7, lineHeight: 112);
  static final TextStyle score = display(88,
      weight: FontWeight.w700, letterSpacing: -5, lineHeight: 96);
  static final TextStyle h1 =
      display(30, letterSpacing: -1, lineHeight: 38);
  static final TextStyle countryName =
      display(34, letterSpacing: -1, lineHeight: 40);
  static final TextStyle question =
      display(25, letterSpacing: -0.5, lineHeight: 32);
  static final TextStyle h2 = display(19, lineHeight: 26);
  static final TextStyle title = display(17, lineHeight: 22);
  static final TextStyle cardTitle = display(16, lineHeight: 20);
  static final TextStyle placeTitle = display(20, lineHeight: 25);

  static final TextStyle body =
      bodySized(15, color: AtlasColors.inkSoft, lineHeight: 22);
  static final TextStyle bodyStrong =
      bodySized(16, weight: FontWeight.w600, lineHeight: 22);
  static final TextStyle label = bodySized(14, weight: FontWeight.w600);
  static final TextStyle small =
      bodySized(13, color: AtlasColors.muted, lineHeight: 18);
  static final TextStyle button = bodySized(16, weight: FontWeight.w600);
  static final TextStyle navLabel = bodySized(12, weight: FontWeight.w600);

  static final TextStyle mono = monoSized(12);
}
