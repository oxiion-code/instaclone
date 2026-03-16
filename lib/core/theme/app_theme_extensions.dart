// ============================================================
// app_theme_extensions.dart — Custom ThemeExtension tokens
// Provides Instagram-specific semantic tokens that are NOT
// covered by Material's ColorScheme, accessible via
// Theme.of(context).extension<InstagramTheme>()!
// ============================================================

import 'package:flutter/material.dart';
import 'app_colors.dart';
import 'app_text_styles.dart';

// ──────────────────────────────────────────────────────────────
/// A ThemeExtension that holds all Instagram-specific semantic
/// tokens — story rings, like colours, verified tick, etc.
/// Register it inside your ThemeData.extensions list.
// ──────────────────────────────────────────────────────────────
class InstagramTheme extends ThemeExtension<InstagramTheme> {
  const InstagramTheme({
    required this.storyRingGradient,
    required this.storyRingSeenColor,
    required this.likeColor,
    required this.verifiedColor,
    required this.surfaceVariant,
    required this.dividerColor,
    required this.placeholderColor,
    required this.inputFill,
    required this.inputBorder,
    required this.bottomNavColor,
    required this.bottomNavBorder,
    required this.textSecondary,
    required this.textTertiary,
    required this.textLink,
    required this.iconMuted,
    required this.usernameBoldStyle,
    required this.captionStyle,
    required this.timestampStyle,
    required this.countLabelStyle,
    required this.storyUsernameStyle,
    required this.profileStatNumberStyle,
    required this.profileStatLabelStyle,
    required this.messagePreviewStyle,
    required this.sectionHeaderStyle,
    required this.notificationDot,
    required this.dmBubbleSentColor,
    required this.dmBubbleReceivedColor,
  });

  // Story
  final LinearGradient storyRingGradient;
  final Color          storyRingSeenColor;

  // Action colours
  final Color likeColor;
  final Color verifiedColor;
  final Color notificationDot;

  // Surfaces
  final Color surfaceVariant;
  final Color dividerColor;
  final Color placeholderColor;
  final Color inputFill;
  final Color inputBorder;
  final Color bottomNavColor;
  final Color bottomNavBorder;

  // Text colours (semantic)
  final Color textSecondary;
  final Color textTertiary;
  final Color textLink;
  final Color iconMuted;

  // DM bubbles
  final Color dmBubbleSentColor;
  final Color dmBubbleReceivedColor;

  // Text styles
  final TextStyle usernameBoldStyle;
  final TextStyle captionStyle;
  final TextStyle timestampStyle;
  final TextStyle countLabelStyle;
  final TextStyle storyUsernameStyle;
  final TextStyle profileStatNumberStyle;
  final TextStyle profileStatLabelStyle;
  final TextStyle messagePreviewStyle;
  final TextStyle sectionHeaderStyle;

  // ── Light preset ──────────────────────────────────────────
  static const InstagramTheme light = InstagramTheme(
    storyRingGradient: LinearGradient(
      colors: AppColors.storyRingGradient,
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
    ),
    storyRingSeenColor:     AppColors.storySeenLight,
    likeColor:              AppColors.like,
    verifiedColor:          AppColors.verified,
    notificationDot:        AppColors.notificationDot,
    surfaceVariant:         AppColors.lightSurfaceVariant,
    dividerColor:           AppColors.lightDivider,
    placeholderColor:       AppColors.lightPlaceholder,
    inputFill:              AppColors.lightInputFill,
    inputBorder:            AppColors.lightInputBorder,
    bottomNavColor:         AppColors.lightBottomNav,
    bottomNavBorder:        AppColors.lightBottomNavBorder,
    textSecondary:          AppColors.lightTextSecondary,
    textTertiary:           AppColors.lightTextTertiary,
    textLink:               AppColors.lightTextLink,
    iconMuted:              AppColors.lightIconMuted,
    dmBubbleSentColor:      AppColors.primary,
    dmBubbleReceivedColor:  AppColors.lightInputFill,
    usernameBoldStyle:      AppTextStyles.lightUsernameBold,
    captionStyle:           AppTextStyles.lightCaption,
    timestampStyle:         AppTextStyles.lightTimestamp,
    countLabelStyle:        AppTextStyles.lightCountLabel,
    storyUsernameStyle:     AppTextStyles.lightStoryUsername,
    profileStatNumberStyle: AppTextStyles.lightProfileStatNumber,
    profileStatLabelStyle:  AppTextStyles.lightProfileStatLabel,
    messagePreviewStyle:    AppTextStyles.lightMessagePreview,
    sectionHeaderStyle:     AppTextStyles.lightSectionHeader,
  );

  // ── Dark preset ───────────────────────────────────────────
  static const InstagramTheme dark = InstagramTheme(
    storyRingGradient: LinearGradient(
      colors: AppColors.storyRingGradient,
      begin: Alignment.bottomLeft,
      end: Alignment.topRight,
    ),
    storyRingSeenColor:     AppColors.storySeenDark,
    likeColor:              AppColors.like,
    verifiedColor:          AppColors.verified,
    notificationDot:        AppColors.notificationDot,
    surfaceVariant:         AppColors.darkSurfaceVariant,
    dividerColor:           AppColors.darkDivider,
    placeholderColor:       AppColors.darkPlaceholder,
    inputFill:              AppColors.darkInputFill,
    inputBorder:            AppColors.darkInputBorder,
    bottomNavColor:         AppColors.darkBottomNav,
    bottomNavBorder:        AppColors.darkBottomNavBorder,
    textSecondary:          AppColors.darkTextSecondary,
    textTertiary:           AppColors.darkTextTertiary,
    textLink:               AppColors.darkTextLink,
    iconMuted:              AppColors.darkIconMuted,
    dmBubbleSentColor:      AppColors.primary,
    dmBubbleReceivedColor:  AppColors.darkSurfaceElevated,
    usernameBoldStyle:      AppTextStyles.darkUsernameBold,
    captionStyle:           AppTextStyles.darkCaption,
    timestampStyle:         AppTextStyles.darkTimestamp,
    countLabelStyle:        AppTextStyles.darkCountLabel,
    storyUsernameStyle:     AppTextStyles.darkStoryUsername,
    profileStatNumberStyle: AppTextStyles.darkProfileStatNumber,
    profileStatLabelStyle:  AppTextStyles.darkProfileStatLabel,
    messagePreviewStyle:    AppTextStyles.darkMessagePreview,
    sectionHeaderStyle:     AppTextStyles.darkSectionHeader,
  );

  // ── ThemeExtension boilerplate ────────────────────────────
  @override
  InstagramTheme copyWith({
    LinearGradient? storyRingGradient,
    Color? storyRingSeenColor,
    Color? likeColor,
    Color? verifiedColor,
    Color? notificationDot,
    Color? surfaceVariant,
    Color? dividerColor,
    Color? placeholderColor,
    Color? inputFill,
    Color? inputBorder,
    Color? bottomNavColor,
    Color? bottomNavBorder,
    Color? textSecondary,
    Color? textTertiary,
    Color? textLink,
    Color? iconMuted,
    Color? dmBubbleSentColor,
    Color? dmBubbleReceivedColor,
    TextStyle? usernameBoldStyle,
    TextStyle? captionStyle,
    TextStyle? timestampStyle,
    TextStyle? countLabelStyle,
    TextStyle? storyUsernameStyle,
    TextStyle? profileStatNumberStyle,
    TextStyle? profileStatLabelStyle,
    TextStyle? messagePreviewStyle,
    TextStyle? sectionHeaderStyle,
  }) =>
      InstagramTheme(
        storyRingGradient:     storyRingGradient     ?? this.storyRingGradient,
        storyRingSeenColor:    storyRingSeenColor    ?? this.storyRingSeenColor,
        likeColor:             likeColor             ?? this.likeColor,
        verifiedColor:         verifiedColor         ?? this.verifiedColor,
        notificationDot:       notificationDot       ?? this.notificationDot,
        surfaceVariant:        surfaceVariant         ?? this.surfaceVariant,
        dividerColor:          dividerColor          ?? this.dividerColor,
        placeholderColor:      placeholderColor      ?? this.placeholderColor,
        inputFill:             inputFill             ?? this.inputFill,
        inputBorder:           inputBorder           ?? this.inputBorder,
        bottomNavColor:        bottomNavColor        ?? this.bottomNavColor,
        bottomNavBorder:       bottomNavBorder       ?? this.bottomNavBorder,
        textSecondary:         textSecondary         ?? this.textSecondary,
        textTertiary:          textTertiary          ?? this.textTertiary,
        textLink:              textLink              ?? this.textLink,
        iconMuted:             iconMuted             ?? this.iconMuted,
        dmBubbleSentColor:     dmBubbleSentColor     ?? this.dmBubbleSentColor,
        dmBubbleReceivedColor: dmBubbleReceivedColor ?? this.dmBubbleReceivedColor,
        usernameBoldStyle:     usernameBoldStyle     ?? this.usernameBoldStyle,
        captionStyle:          captionStyle          ?? this.captionStyle,
        timestampStyle:        timestampStyle        ?? this.timestampStyle,
        countLabelStyle:       countLabelStyle       ?? this.countLabelStyle,
        storyUsernameStyle:    storyUsernameStyle    ?? this.storyUsernameStyle,
        profileStatNumberStyle:profileStatNumberStyle?? this.profileStatNumberStyle,
        profileStatLabelStyle: profileStatLabelStyle ?? this.profileStatLabelStyle,
        messagePreviewStyle:   messagePreviewStyle   ?? this.messagePreviewStyle,
        sectionHeaderStyle:    sectionHeaderStyle    ?? this.sectionHeaderStyle,
      );

  @override
  InstagramTheme lerp(InstagramTheme? other, double t) {
    if (other == null) return this;
    return InstagramTheme(
      storyRingGradient:     other.storyRingGradient,
      storyRingSeenColor:    Color.lerp(storyRingSeenColor, other.storyRingSeenColor, t)!,
      likeColor:             Color.lerp(likeColor,          other.likeColor,          t)!,
      verifiedColor:         Color.lerp(verifiedColor,      other.verifiedColor,      t)!,
      notificationDot:       Color.lerp(notificationDot,    other.notificationDot,    t)!,
      surfaceVariant:        Color.lerp(surfaceVariant,      other.surfaceVariant,     t)!,
      dividerColor:          Color.lerp(dividerColor,        other.dividerColor,       t)!,
      placeholderColor:      Color.lerp(placeholderColor,    other.placeholderColor,   t)!,
      inputFill:             Color.lerp(inputFill,           other.inputFill,          t)!,
      inputBorder:           Color.lerp(inputBorder,         other.inputBorder,        t)!,
      bottomNavColor:        Color.lerp(bottomNavColor,      other.bottomNavColor,     t)!,
      bottomNavBorder:       Color.lerp(bottomNavBorder,     other.bottomNavBorder,    t)!,
      textSecondary:         Color.lerp(textSecondary,       other.textSecondary,      t)!,
      textTertiary:          Color.lerp(textTertiary,        other.textTertiary,       t)!,
      textLink:              Color.lerp(textLink,            other.textLink,           t)!,
      iconMuted:             Color.lerp(iconMuted,           other.iconMuted,          t)!,
      dmBubbleSentColor:     Color.lerp(dmBubbleSentColor,   other.dmBubbleSentColor,  t)!,
      dmBubbleReceivedColor: Color.lerp(dmBubbleReceivedColor,other.dmBubbleReceivedColor,t)!,
      usernameBoldStyle:     TextStyle.lerp(usernameBoldStyle,     other.usernameBoldStyle,     t)!,
      captionStyle:          TextStyle.lerp(captionStyle,          other.captionStyle,          t)!,
      timestampStyle:        TextStyle.lerp(timestampStyle,        other.timestampStyle,        t)!,
      countLabelStyle:       TextStyle.lerp(countLabelStyle,       other.countLabelStyle,       t)!,
      storyUsernameStyle:    TextStyle.lerp(storyUsernameStyle,    other.storyUsernameStyle,    t)!,
      profileStatNumberStyle:TextStyle.lerp(profileStatNumberStyle,other.profileStatNumberStyle,t)!,
      profileStatLabelStyle: TextStyle.lerp(profileStatLabelStyle, other.profileStatLabelStyle, t)!,
      messagePreviewStyle:   TextStyle.lerp(messagePreviewStyle,   other.messagePreviewStyle,   t)!,
      sectionHeaderStyle:    TextStyle.lerp(sectionHeaderStyle,    other.sectionHeaderStyle,    t)!,
    );
  }
}