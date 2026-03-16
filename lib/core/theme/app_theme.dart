

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'app_colors.dart';
import 'app_dimensions.dart';
import 'app_text_styles.dart';

class AppTheme {
  AppTheme._();
  static ThemeData get light => ThemeData(
    useMaterial3: true,
    brightness: Brightness.light,

    // ── Colour Scheme ──────────────────────────────────────
    colorScheme: const ColorScheme.light(
      primary:         AppColors.primary,
      onPrimary:       AppColors.white,
      secondary:       AppColors.primary,
      onSecondary:     AppColors.white,
      error:           AppColors.error,
      onError:         AppColors.white,
      surface:         AppColors.lightSurface,
      onSurface:       AppColors.lightTextPrimary,
      surfaceContainerHighest: AppColors.lightSurfaceVariant,
      outline:         AppColors.lightBorder,
    ),

    scaffoldBackgroundColor: AppColors.lightBackground,
    canvasColor:             AppColors.lightBackground,
    cardColor:               AppColors.lightSurface,
    dividerColor:            AppColors.lightDivider,

    // ── AppBar ─────────────────────────────────────────────
    appBarTheme: const AppBarTheme(
      backgroundColor:    AppColors.lightBackground,
      foregroundColor:    AppColors.lightTextPrimary,
      elevation:          0,
      scrolledUnderElevation: 0,
      centerTitle:        false,
      titleSpacing:       AppDimensions.appBarHorizontalPad,
      toolbarHeight:      AppDimensions.appBarHeight,
      iconTheme:          IconThemeData(
        color: AppColors.lightIcon,
        size: AppDimensions.appBarIconSize,
      ),
      actionsIconTheme:   IconThemeData(
        color: AppColors.lightIcon,
        size: AppDimensions.appBarIconSize,
      ),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor:          Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness:     Brightness.light,
      ),
      titleTextStyle: AppTextStyles.lightAppBarTitle,
    ),

    // ── Bottom Navigation Bar ──────────────────────────────
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor:       AppColors.lightBottomNav,
      selectedItemColor:     AppColors.lightIcon,
      unselectedItemColor:   AppColors.lightIconMuted,
      showSelectedLabels:    false,
      showUnselectedLabels:  false,
      type:                  BottomNavigationBarType.fixed,
      elevation:             0,
    ),

    // ── Tab Bar ────────────────────────────────────────────
    tabBarTheme: const TabBarThemeData(
      labelColor:        AppColors.lightTextPrimary,
      unselectedLabelColor: AppColors.lightIconMuted,
      indicatorColor:    AppColors.lightTextPrimary,
      indicatorSize:     TabBarIndicatorSize.tab,
      labelPadding:      EdgeInsets.zero,
      dividerColor:      AppColors.lightDivider,
    ),

    // ── Icon ───────────────────────────────────────────────
    iconTheme: const IconThemeData(
      color: AppColors.lightIcon,
      size: AppDimensions.iconMd,
    ),

    // ── Text ───────────────────────────────────────────────
    textTheme: _buildTextTheme(isDark: false),

    // ── InputDecoration ────────────────────────────────────
    inputDecorationTheme: InputDecorationTheme(
      filled:       true,
      fillColor:    AppColors.lightInputFill,
      hintStyle:    const TextStyle(
        fontSize: 14,
        color: AppColors.lightTextTertiary,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.inputPadH,
        vertical: AppDimensions.inputPadV,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
        borderSide: const BorderSide(
          color: AppColors.lightInputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
        borderSide: const BorderSide(
          color: AppColors.lightInputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
        borderSide: const BorderSide(
          color: AppColors.lightTextTertiary,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
    ),

    // ── ElevatedButton ─────────────────────────────────────
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor:   AppColors.primary,
        foregroundColor:   AppColors.white,
        disabledBackgroundColor: AppColors.primaryMuted,
        disabledForegroundColor: AppColors.white,
        elevation:         0,
        shadowColor:       Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.btnBorderRadius),
        ),
        minimumSize: const Size(double.infinity, AppDimensions.btnHeightLg),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
      ),
    ),

    // ── OutlinedButton ─────────────────────────────────────
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.lightTextPrimary,
        side: const BorderSide(color: AppColors.lightBorder, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.btnBorderRadius),
        ),
        minimumSize: const Size(0, AppDimensions.btnHeightMd),
        elevation: 0,
        textStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // ── TextButton ─────────────────────────────────────────
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        textStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // ── Chip ───────────────────────────────────────────────
    chipTheme: ChipThemeData(
      backgroundColor:   AppColors.lightInputFill,
      selectedColor:     AppColors.primary,
      labelStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.lightTextPrimary,
      ),
      side: const BorderSide(color: AppColors.lightBorder, width: 0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    ),

    // ── Divider ────────────────────────────────────────────
    dividerTheme: const DividerThemeData(
      color:     AppColors.lightDivider,
      thickness: AppDimensions.dividerHeight,
      space:     0,
    ),

    // ── Dialog ─────────────────────────────────────────────
    dialogTheme: DialogThemeData(
      backgroundColor: AppColors.lightSurface,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      elevation: AppDimensions.elevationModal,
      titleTextStyle: AppTextStyles.lightUsernameBold.copyWith(fontSize: 16),
      contentTextStyle: AppTextStyles.lightCaption,
    ),

    // ── BottomSheet ────────────────────────────────────────
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor:    AppColors.lightSurface,
      surfaceTintColor:   Colors.transparent,
      modalBackgroundColor: AppColors.lightSurface,
      modalElevation:     8,
      elevation:          0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.commentSheetBorderRadius),
        ),
      ),
    ),

    // ── Snackbar ───────────────────────────────────────────
    snackBarTheme: SnackBarThemeData(
      backgroundColor:  AppColors.darkSurfaceElevated,
      contentTextStyle: AppTextStyles.lightCaption.copyWith(color: AppColors.white),
      behavior:         SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
    ),

    // ── Switch ─────────────────────────────────────────────
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primary;
        return AppColors.white;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primaryMuted;
        return AppColors.lightInputBorder;
      }),
    ),

    // ── Checkbox ───────────────────────────────────────────
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primary;
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(AppColors.white),
      side: const BorderSide(color: AppColors.lightBorder, width: 1.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
      ),
    ),

    // ── CircularProgressIndicator ──────────────────────────
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color:              AppColors.lightTextPrimary,
      linearTrackColor:   AppColors.lightInputFill,
      circularTrackColor: Colors.transparent,
    ),

    // ── ListTile ───────────────────────────────────────────
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: AppDimensions.postHeaderPadH),
      dense: false,
      visualDensity: VisualDensity.standard,
      iconColor: AppColors.lightIcon,
    ),

    // ── Popup Menu ─────────────────────────────────────────
    popupMenuTheme: PopupMenuThemeData(
      color:       AppColors.lightSurface,
      elevation:   4,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
      textStyle: AppTextStyles.lightCaption,
    ),

    // ── Card ───────────────────────────────────────────────
    cardTheme: const CardThemeData(
      color:           AppColors.lightSurface,
      elevation:       0,
      shadowColor:     Colors.transparent,
      surfaceTintColor: Colors.transparent,
      margin:          EdgeInsets.zero,
    ),

    // ── Tooltip ────────────────────────────────────────────
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.darkSurfaceElevated,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
      ),
      textStyle: const TextStyle(
        fontSize: 12,
        color: AppColors.white,
      ),
    ),

    // ── Splash / Highlight ─────────────────────────────────
    splashColor:      Colors.black12,
    highlightColor:   Colors.transparent,
    splashFactory:    InkRipple.splashFactory,
  );

  // ────────────────────────────────────────────────────────
  // DARK THEME
  // ────────────────────────────────────────────────────────
  static ThemeData get dark => ThemeData(
    useMaterial3: true,
    brightness: Brightness.dark,

    // ── Colour Scheme ──────────────────────────────────────
    colorScheme: const ColorScheme.dark(
      primary:         AppColors.primary,
      onPrimary:       AppColors.white,
      secondary:       AppColors.primary,
      onSecondary:     AppColors.white,
      error:           AppColors.error,
      onError:         AppColors.white,
      surface:         AppColors.darkSurface,
      onSurface:       AppColors.darkTextPrimary,
      surfaceContainerHighest: AppColors.darkSurfaceVariant,
      outline:         AppColors.darkBorder,
    ),

    scaffoldBackgroundColor: AppColors.darkBackground,
    canvasColor:             AppColors.darkBackground,
    cardColor:               AppColors.darkSurface,
    dividerColor:            AppColors.darkDivider,

    // ── AppBar ─────────────────────────────────────────────
    appBarTheme: const AppBarTheme(
      backgroundColor:    AppColors.darkBackground,
      foregroundColor:    AppColors.darkTextPrimary,
      elevation:          0,
      scrolledUnderElevation: 0,
      centerTitle:        false,
      titleSpacing:       AppDimensions.appBarHorizontalPad,
      toolbarHeight:      AppDimensions.appBarHeight,
      iconTheme:          IconThemeData(
        color: AppColors.darkIcon,
        size: AppDimensions.appBarIconSize,
      ),
      actionsIconTheme:   IconThemeData(
        color: AppColors.darkIcon,
        size: AppDimensions.appBarIconSize,
      ),
      systemOverlayStyle: SystemUiOverlayStyle(
        statusBarColor:          Colors.transparent,
        statusBarIconBrightness: Brightness.light,
        statusBarBrightness:     Brightness.dark,
      ),
      titleTextStyle: AppTextStyles.darkAppBarTitle,
    ),

    // ── Bottom Navigation Bar ──────────────────────────────
    bottomNavigationBarTheme: const BottomNavigationBarThemeData(
      backgroundColor:       AppColors.darkBottomNav,
      selectedItemColor:     AppColors.darkIcon,
      unselectedItemColor:   AppColors.darkIconMuted,
      showSelectedLabels:    false,
      showUnselectedLabels:  false,
      type:                  BottomNavigationBarType.fixed,
      elevation:             0,
    ),

    // ── Tab Bar ────────────────────────────────────────────
    tabBarTheme: const TabBarThemeData(
      labelColor:           AppColors.darkTextPrimary,
      unselectedLabelColor: AppColors.darkIconMuted,
      indicatorColor:       AppColors.darkTextPrimary,
      indicatorSize:        TabBarIndicatorSize.tab,
      labelPadding:         EdgeInsets.zero,
      dividerColor:         AppColors.darkDivider,
    ),

    // ── Icon ───────────────────────────────────────────────
    iconTheme: const IconThemeData(
      color: AppColors.darkIcon,
      size: AppDimensions.iconMd,
    ),

    // ── Text ───────────────────────────────────────────────
    textTheme: _buildTextTheme(isDark: true),

    // ── InputDecoration ────────────────────────────────────
    inputDecorationTheme: InputDecorationTheme(
      filled:       true,
      fillColor:    AppColors.darkInputFill,
      hintStyle:    const TextStyle(
        fontSize: 14,
        color: AppColors.darkTextTertiary,
      ),
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.inputPadH,
        vertical: AppDimensions.inputPadV,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
        borderSide: const BorderSide(
          color: AppColors.darkInputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
        borderSide: const BorderSide(
          color: AppColors.darkInputBorder,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
        borderSide: const BorderSide(
          color: AppColors.darkTextTertiary,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(AppDimensions.inputBorderRadius),
        borderSide: const BorderSide(
          color: AppColors.error,
          width: AppDimensions.inputBorderWidth,
        ),
      ),
    ),

    // ── ElevatedButton ─────────────────────────────────────
    elevatedButtonTheme: ElevatedButtonThemeData(
      style: ElevatedButton.styleFrom(
        backgroundColor:   AppColors.primary,
        foregroundColor:   AppColors.white,
        disabledBackgroundColor: AppColors.primaryMuted,
        disabledForegroundColor: AppColors.white,
        elevation:         0,
        shadowColor:       Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.btnBorderRadius),
        ),
        minimumSize: const Size(double.infinity, AppDimensions.btnHeightLg),
        textStyle: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.1,
        ),
      ),
    ),

    // ── OutlinedButton ─────────────────────────────────────
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        foregroundColor: AppColors.darkTextPrimary,
        side: const BorderSide(color: AppColors.darkBorder, width: 1),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.btnBorderRadius),
        ),
        minimumSize: const Size(0, AppDimensions.btnHeightMd),
        elevation: 0,
        textStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // ── TextButton ─────────────────────────────────────────
    textButtonTheme: TextButtonThemeData(
      style: TextButton.styleFrom(
        foregroundColor: AppColors.primary,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 2),
        textStyle: const TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
    ),

    // ── Chip ───────────────────────────────────────────────
    chipTheme: ChipThemeData(
      backgroundColor:   AppColors.darkSurfaceElevated,
      selectedColor:     AppColors.primary,
      labelStyle: const TextStyle(
        fontSize: 13,
        fontWeight: FontWeight.w400,
        color: AppColors.darkTextPrimary,
      ),
      side: const BorderSide(color: AppColors.darkBorder, width: 0.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    ),

    // ── Divider ────────────────────────────────────────────
    dividerTheme: const DividerThemeData(
      color:     AppColors.darkDivider,
      thickness: AppDimensions.dividerHeight,
      space:     0,
    ),

    // ── Dialog ─────────────────────────────────────────────
    dialogTheme: DialogThemeData(
      backgroundColor:  AppColors.darkSurfaceVariant,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusLg),
      ),
      elevation: AppDimensions.elevationModal,
      titleTextStyle:   AppTextStyles.darkUsernameBold.copyWith(fontSize: 16),
      contentTextStyle: AppTextStyles.darkCaption,
    ),

    // ── BottomSheet ────────────────────────────────────────
    bottomSheetTheme: const BottomSheetThemeData(
      backgroundColor:      AppColors.darkSurfaceVariant,
      modalBackgroundColor: AppColors.darkSurfaceVariant,
      surfaceTintColor:     Colors.transparent,
      modalElevation:       8,
      elevation:            0,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppDimensions.commentSheetBorderRadius),
        ),
      ),
    ),

    // ── Snackbar ───────────────────────────────────────────
    snackBarTheme: SnackBarThemeData(
      backgroundColor:  AppColors.darkSurfaceElevated,
      contentTextStyle: AppTextStyles.darkCaption.copyWith(color: AppColors.white),
      behavior:         SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
    ),

    // ── Switch ─────────────────────────────────────────────
    switchTheme: SwitchThemeData(
      thumbColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primary;
        return AppColors.white;
      }),
      trackColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primaryMuted;
        return AppColors.darkBorder;
      }),
    ),

    // ── Checkbox ───────────────────────────────────────────
    checkboxTheme: CheckboxThemeData(
      fillColor: WidgetStateProperty.resolveWith((states) {
        if (states.contains(WidgetState.selected)) return AppColors.primary;
        return Colors.transparent;
      }),
      checkColor: WidgetStateProperty.all(AppColors.white),
      side: const BorderSide(color: AppColors.darkBorder, width: 1.5),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(3),
      ),
    ),

    // ── CircularProgressIndicator ──────────────────────────
    progressIndicatorTheme: const ProgressIndicatorThemeData(
      color:              AppColors.darkTextPrimary,
      linearTrackColor:   AppColors.darkSurfaceElevated,
      circularTrackColor: Colors.transparent,
    ),

    // ── ListTile ───────────────────────────────────────────
    listTileTheme: const ListTileThemeData(
      contentPadding: EdgeInsets.symmetric(horizontal: AppDimensions.postHeaderPadH),
      dense: false,
      visualDensity: VisualDensity.standard,
      iconColor: AppColors.darkIcon,
      textColor: AppColors.darkTextPrimary,
    ),

    // ── Popup Menu ─────────────────────────────────────────
    popupMenuTheme: PopupMenuThemeData(
      color:       AppColors.darkSurfaceElevated,
      elevation:   4,
      surfaceTintColor: Colors.transparent,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppDimensions.radiusMd),
      ),
      textStyle: AppTextStyles.darkCaption,
    ),

    // ── Card ───────────────────────────────────────────────
    cardTheme: const CardThemeData(
      color:           AppColors.darkSurface,
      elevation:       0,
      shadowColor:     Colors.transparent,
      surfaceTintColor: Colors.transparent,
      margin:          EdgeInsets.zero,
    ),

    // ── Tooltip ────────────────────────────────────────────
    tooltipTheme: TooltipThemeData(
      decoration: BoxDecoration(
        color: AppColors.darkSurfaceElevated,
        borderRadius: BorderRadius.circular(AppDimensions.radiusSm),
      ),
      textStyle: const TextStyle(
        fontSize: 12,
        color: AppColors.white,
      ),
    ),

    // ── Splash / Highlight ─────────────────────────────────
    splashColor:    Colors.white10,
    highlightColor: Colors.transparent,
    splashFactory:  InkRipple.splashFactory,
  );

  // ────────────────────────────────────────────────────────
  // SHARED TEXT THEME BUILDER
  // ────────────────────────────────────────────────────────
  static TextTheme _buildTextTheme({required bool isDark}) {
    final primary   = isDark ? AppColors.darkTextPrimary   : AppColors.lightTextPrimary;
    final secondary = isDark ? AppColors.darkTextSecondary : AppColors.lightTextSecondary;
    final tertiary  = isDark ? AppColors.darkTextTertiary  : AppColors.lightTextTertiary;

    return TextTheme(
      // Display
      displayLarge:  TextStyle(fontSize: 32, fontWeight: FontWeight.w700, color: primary, letterSpacing: -1.0),
      displayMedium: TextStyle(fontSize: 28, fontWeight: FontWeight.w700, color: primary, letterSpacing: -0.5),
      displaySmall:  TextStyle(fontSize: 24, fontWeight: FontWeight.w700, color: primary, letterSpacing: -0.5),
      // Headline
      headlineLarge:  TextStyle(fontSize: 22, fontWeight: FontWeight.w700, color: primary),
      headlineMedium: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: primary),
      headlineSmall:  TextStyle(fontSize: 18, fontWeight: FontWeight.w700, color: primary),
      // Title
      titleLarge:  TextStyle(fontSize: 17, fontWeight: FontWeight.w700, color: primary, letterSpacing: -0.3),
      titleMedium: TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: primary),
      titleSmall:  TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: primary),
      // Body
      bodyLarge:   TextStyle(fontSize: 15, fontWeight: FontWeight.w400, color: primary, height: 1.4),
      bodyMedium:  TextStyle(fontSize: 13, fontWeight: FontWeight.w400, color: primary, height: 1.4),
      bodySmall:   TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: secondary),
      // Label
      labelLarge:  TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: primary),
      labelMedium: TextStyle(fontSize: 12, fontWeight: FontWeight.w500, color: secondary),
      labelSmall:  TextStyle(fontSize: 11, fontWeight: FontWeight.w400, color: tertiary, letterSpacing: 0.1),
    );
  }
}