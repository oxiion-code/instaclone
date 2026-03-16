

import 'package:flutter/material.dart';
import 'package:instaclone/presentation/feed/screens/home_feed_screen.dart';

import 'core/theme/app_theme.dart';
import 'core/theme/app_theme_extensions.dart';


void main() => runApp(const InstagramApp());

class InstagramApp extends StatelessWidget {
  const InstagramApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram',
      debugShowCheckedModeBanner: false,

      // ── Theme wiring ──────────────────────────────────────
      theme:     _withExtension(AppTheme.light, InstagramTheme.light),
      darkTheme: _withExtension(AppTheme.dark,  InstagramTheme.dark),
      themeMode: ThemeMode.system, // or ThemeMode.light / .dark

      home:HomeFeedScreen(),
    );
  }

  /// Attaches the InstagramTheme extension to the base ThemeData.
  ThemeData _withExtension(ThemeData base, InstagramTheme ext) =>
      base.copyWith(extensions: [ext]);
}