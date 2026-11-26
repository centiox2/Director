import 'package:flutter/material.dart';
import 'tokens.dart';

/// Inter, 13px base, tight tracking (-0.005em), as in the design files.
ThemeData buildTheme(Brightness brightness) {
  final t = brightness == Brightness.dark ? DirectorTokens.dark : DirectorTokens.light;

  TextStyle style(double size, FontWeight weight, Color color, {double em = -0.005}) =>
      TextStyle(
        fontFamily: 'Inter',
        fontFamilyFallback: const ['Segoe UI', 'Roboto'],
        fontSize: size,
        fontWeight: weight,
        color: color,
        letterSpacing: size * em,
        height: 1.35,
      );

  final textTheme = TextTheme(
    bodyMedium: style(13, FontWeight.w400, t.text),
    bodySmall: style(12, FontWeight.w400, t.muted),
    labelSmall: style(11, FontWeight.w400, t.muted, em: 0),
    titleSmall: style(13, FontWeight.w600, t.text),
    titleMedium: style(15, FontWeight.w600, t.text),
    headlineMedium: style(26, FontWeight.w600, t.text, em: -0.03),
  );

  return ThemeData(
    useMaterial3: true,
    brightness: brightness,
    fontFamily: 'Inter',
    fontFamilyFallback: const ['Segoe UI', 'Roboto'],
    scaffoldBackgroundColor: t.bg,
    canvasColor: t.bg,
    dividerColor: t.border,
    colorScheme: ColorScheme.fromSeed(seedColor: t.accent, brightness: brightness).copyWith(
      primary: t.accent,
      onPrimary: t.onAccent,
      surface: t.card,
      onSurface: t.text,
      error: t.danger,
    ),
    textTheme: textTheme,
    splashFactory: NoSplash.splashFactory,
    highlightColor: Colors.transparent,
    extensions: <ThemeExtension<dynamic>>[t],
  );
}
