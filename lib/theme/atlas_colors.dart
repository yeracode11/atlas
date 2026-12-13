import 'package:flutter/painting.dart';

/// Палитра Atlas: бумажный фон, графитовый текст, один кирпичный акцент.
abstract final class AtlasColors {
  static const Color paper = Color(0xFFF3F1EA);
  static const Color surface = Color(0xFFFFFFFF);

  static const Color ink = Color(0xFF16181C);
  static const Color inkSoft = Color(0xFF3F4249);
  static const Color muted = Color(0xFF5E6168);
  static const Color faint = Color(0xFF8A8D94);

  static const Color line = Color(0xFFE4E1D8);
  static const Color lineSoft = Color(0xFFECE9E1);
  static const Color chipBorder = Color(0xFFD9D5CA);
  static const Color track = Color(0xFFDDD9CF);
  static const Color lockedStamp = Color(0xFFB3AFA4);
  static const Color disabled = Color(0xFFE4E1D8);

  /// Фон карты, пока грузятся тайлы.
  static const Color mapBackground = Color(0xFFECE8DD);

  static const Color accent = Color(0xFFC83A14);
  static const Color stampBlue = Color(0xFF1D4ED8);

  static const Color success = Color(0xFF1F7A4D);
  static const Color successBg = Color(0xFFE3F1E9);
  static const Color errorBg = Color(0xFFFBE7E1);

  /// Цвета на тёмных карточках.
  static const Color onInk = Color(0xFFFFFFFF);
  static const Color onInkMuted = Color(0xFFC9CBD1);
  static const Color onInkFaint = Color(0xFFB9BCC3);
  static const Color inkRaised = Color(0xFF24272D);
  static const Color inkTrack = Color(0xFF33363D);
}
