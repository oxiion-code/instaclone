// ============================================================
// app_decorations.dart — Instagram Clone Decoration System
// Gradients, box shadows, borders, shimmer, and common
// BoxDecoration objects used throughout the app.
// ============================================================

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';

abstract class AppDecorations {

  // ─────────────────────────────────────────────────────────
  // GRADIENTS
  // ─────────────────────────────────────────────────────────

  /// Instagram's story ring gradient (bottom-left → top-right)
  static const storyRingGradient = LinearGradient(
    colors: AppColors.storyRingGradient,
    begin: Alignment.bottomLeft,
    end: Alignment.topRight,
  );

  /// Gradient version for a SweepGradient ring (closer to native behaviour)
  static const storySweepGradient = SweepGradient(
    colors: AppColors.storyRingGradient,
    startAngle: 0.0,
    endAngle: 6.28318, // 2π
  );

  /// Brand gradient for buttons / highlights
  static const brandGradient = LinearGradient(
    colors: AppColors.brandGradient,
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
  );

  /// Dark overlay gradient (used over images for caption legibility)
  static const imageOverlayBottom = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xB3000000)],
    stops: [0.5, 1.0],
  );

  static const imageOverlayTop = LinearGradient(
    begin: Alignment.bottomCenter,
    end: Alignment.topCenter,
    colors: [Colors.transparent, Color(0x80000000)],
    stops: [0.5, 1.0],
  );

  // ─────────────────────────────────────────────────────────
  // STORY RING DECORATIONS
  // ─────────────────────────────────────────────────────────

  /// Gradient ring for unseen story
  static BoxDecoration storyRingUnseen({double size = AppDimensions.storyRingSize}) =>
      BoxDecoration(
        shape: BoxShape.circle,
        gradient: storyRingGradient,
      );

  /// Grey ring for seen story (light)
  static const BoxDecoration storyRingSeenLight = BoxDecoration(
    shape: BoxShape.circle,
    color: AppColors.storySeenLight,
  );

  /// Grey ring for seen story (dark)
  static const BoxDecoration storyRingSeenDark = BoxDecoration(
    shape: BoxShape.circle,
    color: AppColors.storySeenDark,
  );

  // ─────────────────────────────────────────────────────────
  // AVATAR DECORATIONS
  // ─────────────────────────────────────────────────────────

  static BoxDecoration avatarDecoration(Color bg) => BoxDecoration(
    shape: BoxShape.circle,
    color: bg,
  );

  // ─────────────────────────────────────────────────────────
  // INPUT DECORATIONS
  // ─────────────────────────────────────────────────────────

  static InputDecoration searchInputDecoration({
    required bool isDark,
    String hint = 'Search',
    Widget? prefixIcon,
  }) =>
      InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 14,
          color: isDark ? AppColors.darkTextTertiary : AppColors.lightTextTertiary,
        ),
        prefixIcon: prefixIcon ??
            Icon(
              Icons.search,
              size: 20,
              color: isDark ? AppColors.darkTextTertiary : AppColors.lightTextTertiary,
            ),
        filled: true,
        fillColor: isDark ? AppColors.darkInputFill : AppColors.lightInputFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.searchBarPadH,
          vertical: 8,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.searchBarBorderRadius),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.searchBarBorderRadius),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.searchBarBorderRadius),
          borderSide: BorderSide.none,
        ),
      );

  static InputDecoration authInputDecoration({
    required bool isDark,
    required String hint,
    bool obscure = false,
    Widget? suffixIcon,
  }) =>
      InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(
          fontSize: 14,
          color: isDark ? AppColors.darkTextTertiary : AppColors.lightTextTertiary,
        ),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: isDark ? AppColors.darkInputFill : AppColors.lightInputFill,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.inputPadH,
          vertical: AppDimensions.inputPadV,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkInputBorder : AppColors.lightInputBorder,
            width: AppDimensions.inputBorderWidth,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkInputBorder : AppColors.lightInputBorder,
            width: AppDimensions.inputBorderWidth,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
          borderSide: BorderSide(
            color: isDark ? AppColors.darkTextTertiary : AppColors.lightTextTertiary,
            width: AppDimensions.inputBorderWidth,
          ),
        ),
      );

  static InputDecoration commentInputDecoration({required bool isDark}) =>
      InputDecoration(
        hintText: 'Add a comment…',
        hintStyle: TextStyle(
          fontSize: 13,
          color: isDark ? AppColors.darkTextTertiary : AppColors.lightTextTertiary,
        ),
        border: InputBorder.none,
        enabledBorder: InputBorder.none,
        focusedBorder: InputBorder.none,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: AppDimensions.commentPadH,
          vertical: AppDimensions.commentPadV,
        ),
      );

  // ─────────────────────────────────────────────────────────
  // BUTTON DECORATIONS
  // ─────────────────────────────────────────────────────────

  /// Blue solid primary button (Follow, Share, etc.)
  static BoxDecoration primaryButtonDecoration = BoxDecoration(
    color: AppColors.primary,
    borderRadius: BorderRadius.circular(AppDimensions.btnBorderRadius),
  );

  /// Outlined secondary button (Following, Message, etc.)
  static BoxDecoration secondaryButtonDecorationLight = BoxDecoration(
    border: Border.all(color: AppColors.lightBorder, width: 1),
    borderRadius: BorderRadius.circular(AppDimensions.btnBorderRadius),
  );

  static BoxDecoration secondaryButtonDecorationDark = BoxDecoration(
    border: Border.all(color: AppColors.darkBorder, width: 1),
    borderRadius: BorderRadius.circular(AppDimensions.btnBorderRadius),
  );

  // ─────────────────────────────────────────────────────────
  // CARD / CONTAINER
  // ─────────────────────────────────────────────────────────

  static const BoxDecoration postCardDecoration = BoxDecoration(
    color: AppColors.lightBackground,
  );

  static const BoxDecoration postCardDecorationDark = BoxDecoration(
    color: AppColors.darkBackground,
  );

  static BoxDecoration surfaceLight({double radius = 0}) => BoxDecoration(
    color: AppColors.lightSurface,
    borderRadius: BorderRadius.circular(radius),
  );

  static BoxDecoration surfaceDark({double radius = 0}) => BoxDecoration(
    color: AppColors.darkSurface,
    borderRadius: BorderRadius.circular(radius),
  );

  // ─────────────────────────────────────────────────────────
  // SHIMMER / PLACEHOLDER DECORATIONS
  // ─────────────────────────────────────────────────────────

  static BoxDecoration shimmerLight = const BoxDecoration(
    color: AppColors.lightPlaceholder,
  );

  static BoxDecoration shimmerDark = const BoxDecoration(
    color: AppColors.darkPlaceholder,
  );

  static BoxDecoration shimmerCircleLight = const BoxDecoration(
    shape: BoxShape.circle,
    color: AppColors.lightPlaceholder,
  );

  static BoxDecoration shimmerCircleDark = const BoxDecoration(
    shape: BoxShape.circle,
    color: AppColors.darkPlaceholder,
  );

  static BoxDecoration shimmerRoundedLight({double radius = 4}) => BoxDecoration(
    color: AppColors.lightPlaceholder,
    borderRadius: BorderRadius.circular(radius),
  );

  static BoxDecoration shimmerRoundedDark({double radius = 4}) => BoxDecoration(
    color: AppColors.darkPlaceholder,
    borderRadius: BorderRadius.circular(radius),
  );

  // ─────────────────────────────────────────────────────────
  // BOTTOM SHEET
  // ─────────────────────────────────────────────────────────

  static BoxDecoration bottomSheetLight = BoxDecoration(
    color: AppColors.lightSurface,
    borderRadius: const BorderRadius.vertical(
      top: Radius.circular(AppDimensions.commentSheetBorderRadius),
    ),
  );

  static BoxDecoration bottomSheetDark = BoxDecoration(
    color: AppColors.darkSurfaceVariant,
    borderRadius: const BorderRadius.vertical(
      top: Radius.circular(AppDimensions.commentSheetBorderRadius),
    ),
  );

  // ─────────────────────────────────────────────────────────
  // DM Bubble
  // ─────────────────────────────────────────────────────────

  static BoxDecoration dmBubbleSent = BoxDecoration(
    color: AppColors.primary,
    borderRadius: BorderRadius.circular(AppDimensions.dmBubbleBorderRadius),
  );

  static BoxDecoration dmBubbleReceivedLight = BoxDecoration(
    color: AppColors.lightInputFill,
    borderRadius: BorderRadius.circular(AppDimensions.dmBubbleBorderRadius),
  );

  static BoxDecoration dmBubbleReceivedDark = BoxDecoration(
    color: AppColors.darkSurfaceElevated,
    borderRadius: BorderRadius.circular(AppDimensions.dmBubbleBorderRadius),
  );
}