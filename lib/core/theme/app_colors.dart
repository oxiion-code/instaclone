// ============================================================
// app_colors.dart — Instagram Clone Color System
// Pixel-perfect match to Instagram's design language
// ============================================================

import 'package:flutter/material.dart';

/// Core Instagram color palette, both light and dark.
abstract class AppColors {
  // ── Brand Gradient ────────────────────────────────────────
  /// Instagram's iconic gradient (used in story rings, logo, etc.)
  static const List<Color> brandGradient = [
    Color(0xFF833AB4), // purple
    Color(0xFFC13584), // pink-purple
    Color(0xFFE1306C), // hot pink
    Color(0xFFF56040), // orange-red
    Color(0xFFFCAF45), // yellow
  ];

  /// Gradient used specifically for story rings
  static const List<Color> storyRingGradient = [
    Color(0xFF833AB4),
    Color(0xFFC13584),
    Color(0xFFE1306C),
    Color(0xFFF56040),
    Color(0xFFFCAF45),
  ];

  static const storyRingStart = Alignment.bottomLeft;
  static const storyRingEnd   = Alignment.topRight;

  // ── Light Theme ───────────────────────────────────────────
  static const lightBackground       = Color(0xFFFFFFFF);
  static const lightSurface          = Color(0xFFFFFFFF);
  static const lightSurfaceVariant   = Color(0xFFFAFAFA); // feed/explore bg
  static const lightDivider          = Color(0xFFDBDBDB);
  static const lightBorder           = Color(0xFFDBDBDB);
  static const lightPlaceholder      = Color(0xFFEFEFEF); // shimmer base

  static const lightTextPrimary      = Color(0xFF000000);
  static const lightTextSecondary    = Color(0xFF737373); // caption / meta
  static const lightTextTertiary     = Color(0xFF8E8E8E); // placeholder text
  static const lightTextLink         = Color(0xFF00376B); // "More", hashtags
  static const lightTextOnDark       = Color(0xFFFFFFFF);

  static const lightIcon             = Color(0xFF000000);
  static const lightIconMuted        = Color(0xFF8E8E8E);

  static const lightInputFill        = Color(0xFFEFEFEF);
  static const lightInputBorder      = Color(0xFFDBDBDB);

  static const lightBottomNav        = Color(0xFFFFFFFF);
  static const lightBottomNavBorder  = Color(0xFFDBDBDB);

  // ── Dark Theme ────────────────────────────────────────────
  static const darkBackground        = Color(0xFF000000);
  static const darkSurface           = Color(0xFF121212);
  static const darkSurfaceVariant    = Color(0xFF1C1C1C);
  static const darkSurfaceElevated   = Color(0xFF262626);
  static const darkDivider           = Color(0xFF262626);
  static const darkBorder            = Color(0xFF363636);
  static const darkPlaceholder       = Color(0xFF1C1C1C);

  static const darkTextPrimary       = Color(0xFFFFFFFF);
  static const darkTextSecondary     = Color(0xFFA8A8A8);
  static const darkTextTertiary      = Color(0xFF737373);
  static const darkTextLink          = Color(0xFFE0F1FF);
  static const darkTextOnDark        = Color(0xFFFFFFFF);

  static const darkIcon              = Color(0xFFFFFFFF);
  static const darkIconMuted         = Color(0xFF8E8E8E);

  static const darkInputFill         = Color(0xFF262626);
  static const darkInputBorder       = Color(0xFF363636);

  static const darkBottomNav         = Color(0xFF000000);
  static const darkBottomNavBorder   = Color(0xFF262626);

  // ── Semantic / Shared ─────────────────────────────────────
  static const like            = Color(0xFFED4956); // heart filled
  static const verified        = Color(0xFF0095F6); // blue tick
  static const primary         = Color(0xFF0095F6); // buttons, links
  static const primaryMuted    = Color(0xFF4CB5F9); // disabled state
  static const error           = Color(0xFFED4956);
  static const success         = Color(0xFF2ECC71);
  static const warning         = Color(0xFFFCAF45);
  static const white           = Color(0xFFFFFFFF);
  static const black           = Color(0xFF000000);
  static const transparent     = Colors.transparent;

  // ── Story Seen / Unseen ───────────────────────────────────
  static const storySeenLight  = Color(0xFFDBDBDB);
  static const storySeenDark   = Color(0xFF363636);

  // ── Notification dot ─────────────────────────────────────
  static const notificationDot = Color(0xFFED4956);

  // ── Overlay ───────────────────────────────────────────────
  static const overlayLight    = Color(0x80000000); // 50% black
  static const overlayDark     = Color(0xB3000000); // 70% black
}