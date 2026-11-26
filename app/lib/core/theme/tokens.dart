import 'package:flutter/material.dart';

/// Every colour in the app lives here. Widgets read `context.tokens.<name>`;
/// no hex values anywhere else. Values come from the design files, except
/// `mutedDim` (lightened from #6f7480 to meet 4.5:1) and the light theme.
@immutable
class DirectorTokens extends ThemeExtension<DirectorTokens> {
  const DirectorTokens({
    required this.bg,
    required this.sidebar,
    required this.sidebarBorder,
    required this.card,
    required this.border,
    required this.divider,
    required this.searchBorder,
    required this.keyBorder,
    required this.chipBorder,
    required this.navActive,
    required this.avatarBg,
    required this.avatarText,
    required this.text,
    required this.textStrong,
    required this.navText,
    required this.muted,
    required this.mutedDim,
    required this.accent,
    required this.onAccent,
    required this.success,
    required this.warning,
    required this.danger,
  });

  final Color bg;
  final Color sidebar;
  final Color sidebarBorder;
  final Color card;
  final Color border;
  final Color divider;
  final Color searchBorder;
  final Color keyBorder;
  final Color chipBorder;
  final Color navActive;
  final Color avatarBg;
  final Color avatarText;
  final Color text;
  final Color textStrong;
  final Color navText;
  final Color muted;
  final Color mutedDim;
  final Color accent;
  final Color onAccent;
  final Color success;
  final Color warning;
  final Color danger;

  static const dark = DirectorTokens(
    bg: Color(0xFF0A0B0E),
    sidebar: Color(0xFF0C0D11),
    sidebarBorder: Color(0xFF181920),
    card: Color(0xFF101116),
    border: Color(0xFF1C1D24),
    divider: Color(0xFF1A1B22),
    searchBorder: Color(0xFF1F2027),
    keyBorder: Color(0xFF2A2B33),
    chipBorder: Color(0xFF23242C),
    navActive: Color(0xFF17181F),
    avatarBg: Color(0xFF23242C),
    avatarText: Color(0xFFC9CBD2),
    text: Color(0xFFE8E8EC),
    textStrong: Color(0xFFF4F4F6),
    navText: Color(0xFF9A9FA8),
    muted: Color(0xFF8B909A),
    mutedDim: Color(0xFF7A7F8A),
    accent: Color(0xFF7C83FF),
    onAccent: Color(0xFF0A0B0E),
    success: Color(0xFF4CC38A),
    warning: Color(0xFFF5B04C),
    danger: Color(0xFFEF6A6A),
  );

  static const light = DirectorTokens(
    bg: Color(0xFFF6F6F8),
    sidebar: Color(0xFFEEEEF2),
    sidebarBorder: Color(0xFFDFE0E6),
    card: Color(0xFFFFFFFF),
    border: Color(0xFFE2E3E9),
    divider: Color(0xFFECECF0),
    searchBorder: Color(0xFFD8D9E0),
    keyBorder: Color(0xFFCFD1D9),
    chipBorder: Color(0xFFD8D9E0),
    navActive: Color(0xFFE4E5EC),
    avatarBg: Color(0xFFE4E5EC),
    avatarText: Color(0xFF40444F),
    text: Color(0xFF1A1B20),
    textStrong: Color(0xFF0C0D10),
    navText: Color(0xFF4F5460),
    muted: Color(0xFF5D626D),
    mutedDim: Color(0xFF5F6471),
    accent: Color(0xFF4F57E8),
    onAccent: Color(0xFFFFFFFF),
    success: Color(0xFF15794F),
    warning: Color(0xFF995A00),
    danger: Color(0xFFC0392B),
  );

  @override
  DirectorTokens copyWith({
    Color? bg,
    Color? sidebar,
    Color? sidebarBorder,
    Color? card,
    Color? border,
    Color? divider,
    Color? searchBorder,
    Color? keyBorder,
    Color? chipBorder,
    Color? navActive,
    Color? avatarBg,
    Color? avatarText,
    Color? text,
    Color? textStrong,
    Color? navText,
    Color? muted,
    Color? mutedDim,
    Color? accent,
    Color? onAccent,
    Color? success,
    Color? warning,
    Color? danger,
  }) {
    return DirectorTokens(
      bg: bg ?? this.bg,
      sidebar: sidebar ?? this.sidebar,
      sidebarBorder: sidebarBorder ?? this.sidebarBorder,
      card: card ?? this.card,
      border: border ?? this.border,
      divider: divider ?? this.divider,
      searchBorder: searchBorder ?? this.searchBorder,
      keyBorder: keyBorder ?? this.keyBorder,
      chipBorder: chipBorder ?? this.chipBorder,
      navActive: navActive ?? this.navActive,
      avatarBg: avatarBg ?? this.avatarBg,
      avatarText: avatarText ?? this.avatarText,
      text: text ?? this.text,
      textStrong: textStrong ?? this.textStrong,
      navText: navText ?? this.navText,
      muted: muted ?? this.muted,
      mutedDim: mutedDim ?? this.mutedDim,
      accent: accent ?? this.accent,
      onAccent: onAccent ?? this.onAccent,
      success: success ?? this.success,
      warning: warning ?? this.warning,
      danger: danger ?? this.danger,
    );
  }

  @override
  DirectorTokens lerp(ThemeExtension<DirectorTokens>? other, double t) {
    if (other is! DirectorTokens) return this;
    return DirectorTokens(
      bg: Color.lerp(bg, other.bg, t)!,
      sidebar: Color.lerp(sidebar, other.sidebar, t)!,
      sidebarBorder: Color.lerp(sidebarBorder, other.sidebarBorder, t)!,
      card: Color.lerp(card, other.card, t)!,
      border: Color.lerp(border, other.border, t)!,
      divider: Color.lerp(divider, other.divider, t)!,
      searchBorder: Color.lerp(searchBorder, other.searchBorder, t)!,
      keyBorder: Color.lerp(keyBorder, other.keyBorder, t)!,
      chipBorder: Color.lerp(chipBorder, other.chipBorder, t)!,
      navActive: Color.lerp(navActive, other.navActive, t)!,
      avatarBg: Color.lerp(avatarBg, other.avatarBg, t)!,
      avatarText: Color.lerp(avatarText, other.avatarText, t)!,
      text: Color.lerp(text, other.text, t)!,
      textStrong: Color.lerp(textStrong, other.textStrong, t)!,
      navText: Color.lerp(navText, other.navText, t)!,
      muted: Color.lerp(muted, other.muted, t)!,
      mutedDim: Color.lerp(mutedDim, other.mutedDim, t)!,
      accent: Color.lerp(accent, other.accent, t)!,
      onAccent: Color.lerp(onAccent, other.onAccent, t)!,
      success: Color.lerp(success, other.success, t)!,
      warning: Color.lerp(warning, other.warning, t)!,
      danger: Color.lerp(danger, other.danger, t)!,
    );
  }
}

extension DirectorTokensX on BuildContext {
  DirectorTokens get tokens => Theme.of(this).extension<DirectorTokens>()!;
}

/// Spacing and radii, also defined once.
abstract final class Space {
  static const double xs = 4, sm = 8, md = 14, lg = 22, xl = 28;
  static const double sidebarWidth = 232, topBarHeight = 56;
}

abstract final class Radii {
  static const double card = 10, button = 7, chip = 6, key = 5;
}
