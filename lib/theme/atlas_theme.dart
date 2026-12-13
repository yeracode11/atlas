import 'package:flutter/material.dart';

import 'atlas_colors.dart';
import 'atlas_text.dart';

ThemeData buildAtlasTheme() {
  const scheme = ColorScheme.light(
    primary: AtlasColors.ink,
    onPrimary: AtlasColors.onInk,
    secondary: AtlasColors.accent,
    onSecondary: AtlasColors.onInk,
    surface: AtlasColors.surface,
    onSurface: AtlasColors.ink,
    error: AtlasColors.accent,
    onError: AtlasColors.onInk,
  );

  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: AtlasColors.paper,
    fontFamily: AtlasFonts.body,
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        backgroundColor: AtlasColors.ink,
        foregroundColor: AtlasColors.onInk,
        disabledBackgroundColor: AtlasColors.disabled,
        disabledForegroundColor: AtlasColors.muted,
        minimumSize: const Size.fromHeight(56),
        shape: const StadiumBorder(),
        textStyle: AtlasText.button,
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AtlasColors.ink,
        minimumSize: const Size.fromHeight(56),
        shape: const StadiumBorder(),
        side: const BorderSide(color: AtlasColors.ink, width: 1.5),
        textStyle: AtlasText.button,
      ),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: AtlasColors.surface,
      surfaceTintColor: Colors.transparent,
      indicatorColor: AtlasColors.paper,
      elevation: 0,
      height: 72,
      labelTextStyle: WidgetStateProperty.resolveWith(
        (states) => AtlasText.navLabel.copyWith(
          color: states.contains(WidgetState.selected)
              ? AtlasColors.ink
              : AtlasColors.muted,
        ),
      ),
      iconTheme: WidgetStateProperty.resolveWith(
        (states) => IconThemeData(
          size: 24,
          color: states.contains(WidgetState.selected)
              ? AtlasColors.ink
              : AtlasColors.muted,
        ),
      ),
    ),
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor: AtlasColors.surface,
      surfaceTintColor: Colors.transparent,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
    ),
    snackBarTheme: const SnackBarThemeData(
      backgroundColor: AtlasColors.ink,
      behavior: SnackBarBehavior.floating,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      filled: true,
      fillColor: AtlasColors.surface,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide.none,
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(16)),
        borderSide: BorderSide(color: AtlasColors.ink, width: 1.5),
      ),
    ),
  );
}
