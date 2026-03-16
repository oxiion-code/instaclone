// ============================================================
// theme.dart — Barrel export for the Instagram theme system
// Import this single file to access all theme tokens.
// ============================================================
//
// Usage:
//   import 'package:your_app/theme/theme.dart';
//
//   // In MaterialApp:
//   MaterialApp(
//     theme:     AppTheme.light,
//     darkTheme: AppTheme.dark,
//   );
//
//   // Direct token access:
//   AppColors.primary
//   AppDimensions.storyAvatarSize
//   AppTextStyles.lightUsernameBold
//   AppDecorations.storyRingUnseen()
//
//   // Extension access in widgets:
//   final ig = Theme.of(context).extension<InstagramTheme>()!;
//   ig.captionStyle
//   ig.likeColor
// ============================================================

export 'app_colors.dart';
export 'app_text_styles.dart';
export 'app_dimensions.dart';
export 'app_decorations.dart';
export 'app_theme.dart';
export 'app_theme_extensions.dart';