// ============================================================
// app_text_styles.dart — Instagram Clone Typography System
// Instagram uses SF Pro (iOS) / Roboto (Android) — we map
// to the correct system font via fontFamily fallback.
// All weights / sizes pixel-matched to Instagram's UI.
// ============================================================

import 'package:flutter/material.dart';
import 'app_colors.dart';

abstract class AppTextStyles {
  // Instagram uses the system default font.
  // On iOS → SF Pro Display / SF Pro Text
  // On Android → Roboto
  // We leave fontFamily null so Flutter resolves the system font.

  // ── LIGHT THEME TEXT STYLES ────────────────────────────────

  // Navigation / Logo
  static const lightNavLogo = TextStyle(
    fontFamily: 'Billabong', // custom Instagram-style script font (optional asset)
    fontSize: 28,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextPrimary,
    letterSpacing: 0.5,
  );

  // Top app bar title (e.g. "Instagram", "Messages")
  static const lightAppBarTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.lightTextPrimary,
    letterSpacing: -0.3,
  );

  // Username bold (post header, profile)
  static const lightUsernameBold = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.lightTextPrimary,
    letterSpacing: -0.1,
  );

  // Username regular (search, suggestions)
  static const lightUsernameRegular = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextPrimary,
  );

  // Display name / full name
  static const lightDisplayName = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextSecondary,
  );

  // Post caption body
  static const lightCaption = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextPrimary,
    height: 1.4,
  );

  // Hashtag / mention inside caption
  static const lightHashtag = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextLink,
  );

  // Like count, comment count labels
  static const lightCountLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.lightTextPrimary,
  );

  // Time ago / meta info
  static const lightTimestamp = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextSecondary,
    letterSpacing: 0.1,
  );

  // Comment item
  static const lightCommentText = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextPrimary,
    height: 1.4,
  );

  // Comment action (Reply, Like)
  static const lightCommentAction = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.lightTextSecondary,
  );

  // "View all X comments"
  static const lightViewComments = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextSecondary,
  );

  // Profile stats (number)
  static const lightProfileStatNumber = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.lightTextPrimary,
    letterSpacing: -0.2,
  );

  // Profile stats (label: posts, followers, following)
  static const lightProfileStatLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextPrimary,
  );

  // Profile bio
  static const lightProfileBio = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextPrimary,
    height: 1.4,
  );

  // Profile website link
  static const lightProfileLink = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextLink,
  );

  // Button text – primary (blue)
  static const lightButtonPrimary = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    letterSpacing: 0.1,
  );

  // Button text – secondary (outlined)
  static const lightButtonSecondary = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.lightTextPrimary,
  );

  // Button text – text link style (e.g. "Follow")
  static const lightButtonLink = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );

  // Input placeholder
  static const lightInputPlaceholder = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextTertiary,
  );

  // Input text
  static const lightInputText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextPrimary,
  );

  // Auth screen heading (Log in, Sign up)
  static const lightAuthHeading = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.lightTextPrimary,
    letterSpacing: -0.5,
  );

  // Section header (Suggestions, Activity)
  static const lightSectionHeader = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.lightTextPrimary,
  );

  // Explore grid label
  static const lightExploreLabel = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    shadows: [Shadow(color: Color(0x80000000), blurRadius: 4)],
  );

  // Story username below avatar
  static const lightStoryUsername = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextPrimary,
  );

  // Reel view count overlay
  static const lightReelOverlay = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    shadows: [Shadow(color: Color(0x80000000), blurRadius: 4)],
  );

  // DM / Message preview
  static const lightMessagePreview = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.lightTextSecondary,
    height: 1.3,
  );

  // DM / Message unread
  static const lightMessageUnread = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.lightTextPrimary,
    height: 1.3,
  );

  // Tab label (active)
  static const lightTabActive = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.lightTextPrimary,
  );

  // Tab label (inactive)
  static const lightTabInactive = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.lightIconMuted,
  );

  // ── DARK THEME TEXT STYLES ─────────────────────────────────
  // Mirror of light styles, swapping colors for dark palette.

  static const darkNavLogo = TextStyle(
    fontFamily: 'Billabong',
    fontSize: 28,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextPrimary,
    letterSpacing: 0.5,
  );

  static const darkAppBarTitle = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.darkTextPrimary,
    letterSpacing: -0.3,
  );

  static const darkUsernameBold = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.darkTextPrimary,
    letterSpacing: -0.1,
  );

  static const darkUsernameRegular = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextPrimary,
  );

  static const darkDisplayName = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextSecondary,
  );

  static const darkCaption = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextPrimary,
    height: 1.4,
  );

  static const darkHashtag = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextLink,
  );

  static const darkCountLabel = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.darkTextPrimary,
  );

  static const darkTimestamp = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextSecondary,
    letterSpacing: 0.1,
  );

  static const darkCommentText = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextPrimary,
    height: 1.4,
  );

  static const darkCommentAction = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w600,
    color: AppColors.darkTextSecondary,
  );

  static const darkViewComments = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextSecondary,
  );

  static const darkProfileStatNumber = TextStyle(
    fontSize: 17,
    fontWeight: FontWeight.w700,
    color: AppColors.darkTextPrimary,
    letterSpacing: -0.2,
  );

  static const darkProfileStatLabel = TextStyle(
    fontSize: 12,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextPrimary,
  );

  static const darkProfileBio = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextPrimary,
    height: 1.4,
  );

  static const darkProfileLink = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextLink,
  );

  static const darkButtonPrimary = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
    letterSpacing: 0.1,
  );

  static const darkButtonSecondary = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.darkTextPrimary,
  );

  static const darkButtonLink = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w600,
    color: AppColors.primary,
  );

  static const darkInputPlaceholder = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextTertiary,
  );

  static const darkInputText = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextPrimary,
  );

  static const darkAuthHeading = TextStyle(
    fontSize: 24,
    fontWeight: FontWeight.w700,
    color: AppColors.darkTextPrimary,
    letterSpacing: -0.5,
  );

  static const darkSectionHeader = TextStyle(
    fontSize: 14,
    fontWeight: FontWeight.w700,
    color: AppColors.darkTextPrimary,
  );

  static const darkStoryUsername = TextStyle(
    fontSize: 11,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextPrimary,
  );

  static const darkMessagePreview = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w400,
    color: AppColors.darkTextSecondary,
    height: 1.3,
  );

  static const darkMessageUnread = TextStyle(
    fontSize: 13,
    fontWeight: FontWeight.w700,
    color: AppColors.darkTextPrimary,
    height: 1.3,
  );
}