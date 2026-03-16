// ============================================================
// app_dimensions.dart — Instagram Clone Spacing & Sizing
// Every measurement pixel-matched from Instagram's UI.
// ============================================================

abstract class AppDimensions {

  // ── Base spacing scale ────────────────────────────────────
  static const double spacing2  = 2.0;
  static const double spacing4  = 4.0;
  static const double spacing6  = 6.0;
  static const double spacing8  = 8.0;
  static const double spacing10 = 10.0;
  static const double spacing12 = 12.0;
  static const double spacing14 = 14.0;
  static const double spacing16 = 16.0;
  static const double spacing20 = 20.0;
  static const double spacing24 = 24.0;
  static const double spacing32 = 32.0;
  static const double spacing40 = 40.0;
  static const double spacing48 = 48.0;
  static const double spacing56 = 56.0;
  static const double spacing64 = 64.0;

  // ── App Bar ───────────────────────────────────────────────
  static const double appBarHeight           = 44.0;
  static const double appBarHorizontalPad    = 16.0;
  static const double appBarIconSize         = 24.0;
  static const double appBarLogoFontSize     = 28.0;

  // ── Bottom Navigation Bar ─────────────────────────────────
  static const double bottomNavHeight        = 49.0; // iOS safe area excluded
  static const double bottomNavIconSize      = 24.0;
  static const double bottomNavIconSizeActive= 26.0;

  // ── Feed Post Card ────────────────────────────────────────
  static const double postHeaderHeight       = 56.0;
  static const double postHeaderPadH        = 12.0;
  static const double postHeaderPadV        = 8.0;
  static const double postAvatarSize        = 32.0;  // header avatar
  static const double postAvatarBorderWidth = 0.0;
  static const double postActionBarHeight   = 40.0;
  static const double postActionIconSize    = 24.0;
  static const double postActionIconPad     = 4.0;
  static const double postActionBarPadH     = 12.0;
  static const double postActionBarPadV     = 6.0;
  static const double postCaptionPadH       = 12.0;
  static const double postCaptionPadV       = 4.0;
  static const double postTimestampPadH     = 12.0;
  static const double postTimestampPadBottom= 12.0;

  // ── Story Row ─────────────────────────────────────────────
  static const double storyRowHeight         = 104.0; // total row height
  static const double storyAvatarSize        = 56.0;  // inner image
  static const double storyRingSize          = 62.0;  // outer gradient ring
  static const double storyRingStrokeWidth   = 2.5;
  static const double storyRingGap           = 2.5;   // gap between ring and avatar
  static const double storyItemWidth         = 76.0;
  static const double storyHorizontalPad     = 8.0;
  static const double storyUsernameMaxWidth  = 72.0;
  static const double storyPadTop            = 8.0;
  static const double storyPadBottom         = 8.0;

  // ── Avatar Sizes ─────────────────────────────────────────
  static const double avatarXs               = 24.0;
  static const double avatarSm               = 32.0;
  static const double avatarMd               = 44.0;
  static const double avatarLg               = 56.0;
  static const double avatarXl               = 86.0;  // profile screen
  static const double avatarXxl              = 150.0; // full-screen viewer

  // ── Profile Screen ────────────────────────────────────────
  static const double profileHeaderPadH      = 16.0;
  static const double profileHeaderPadV      = 12.0;
  static const double profileStatDividerWidth= 1.0;
  static const double profileBioMaxLines     = 5.0;
  static const double profileTabBarHeight    = 44.0;
  static const double profileTabIconSize     = 24.0;
  static const double profileGridSpacing     = 2.0;   // gap between grid cells
  static const double profileGridCrossCount  = 3.0;

  // ── Buttons ───────────────────────────────────────────────
  static const double btnHeightLg            = 44.0;  // auth buttons
  static const double btnHeightMd            = 32.0;  // profile action buttons
  static const double btnHeightSm            = 28.0;  // follow chip in post
  static const double btnBorderRadius        = 8.0;
  static const double btnBorderRadiusFull    = 100.0; // pill shape
  static const double btnHorizontalPad       = 16.0;

  // ── Input Fields ─────────────────────────────────────────
  static const double inputHeight            = 44.0;
  static const double inputBorderRadius      = 6.0;
  static const double inputPadH             = 12.0;
  static const double inputPadV             = 10.0;
  static const double inputBorderWidth       = 1.0;

  // ── Divider ───────────────────────────────────────────────
  static const double dividerHeight          = 0.5;   // 1px @2x or 0.5 logical
  static const double dividerThick           = 1.0;

  // ── Icons ─────────────────────────────────────────────────
  static const double iconXs                 = 16.0;
  static const double iconSm                 = 20.0;
  static const double iconMd                 = 24.0;
  static const double iconLg                 = 28.0;
  static const double iconXl                 = 32.0;

  // ── Notification dot ─────────────────────────────────────
  static const double notifDotSize           = 8.0;
  static const double notifBadgeMinWidth     = 16.0;
  static const double notifBadgeHeight       = 16.0;
  static const double notifBadgePadH         = 4.0;
  static const double notifBadgeBorderRadius = 8.0;

  // ── Search / Explore ──────────────────────────────────────
  static const double searchBarHeight        = 36.0;
  static const double searchBarBorderRadius  = 10.0;
  static const double searchBarPadH          = 10.0;
  static const double exploreGridGap         = 2.0;

  // ── Comments Sheet ────────────────────────────────────────
  static const double commentSheetBorderRadius = 16.0;
  static const double commentInputHeight     = 40.0;
  static const double commentAvatarSize      = 32.0;
  static const double commentPadH            = 16.0;
  static const double commentPadV            = 8.0;

  // ── DM / Messages ────────────────────────────────────────
  static const double dmRowHeight            = 72.0;
  static const double dmAvatarSize           = 56.0;
  static const double dmPadH                 = 16.0;
  static const double dmPadV                 = 8.0;
  static const double dmBubbleBorderRadius   = 18.0;
  static const double dmBubblePadH           = 12.0;
  static const double dmBubblePadV           = 8.0;

  // ── Reels ────────────────────────────────────────────────
  static const double reelIconSize           = 28.0;
  static const double reelActionPadV         = 12.0;
  static const double reelProgressBarHeight  = 2.0;

  // ── Border Radius ─────────────────────────────────────────
  static const double radiusNone             = 0.0;
  static const double radiusSm              = 4.0;
  static const double radiusMd              = 8.0;
  static const double radiusLg              = 12.0;
  static const double radiusXl              = 16.0;
  static const double radiusFull            = 9999.0;

  // ── Elevation / Shadow ────────────────────────────────────
  static const double elevationNone          = 0.0;
  static const double elevationCard          = 0.0;   // Instagram is flat
  static const double elevationModal         = 8.0;
}