import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:instaclone/core/utils/app_snack_bar.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';

class HomeAppBar extends StatelessWidget implements PreferredSizeWidget {
  const HomeAppBar({
    super.key,
    this.hasNotification = false,
    this.onHeartTap,
    this.onPlusTap,
  });

  final bool hasNotification;
  final VoidCallback? onHeartTap;
  final VoidCallback? onPlusTap;

  @override
  Size get preferredSize =>
      const Size.fromHeight(AppDimensions.appBarHeight);

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark
        ? AppColors.darkBackground
        : AppColors.lightBackground;
    final iconColor =
    isDark ? AppColors.darkIcon : AppColors.lightIcon;

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: isDark
          ? SystemUiOverlayStyle.light
          .copyWith(statusBarColor: Colors.transparent)
          : SystemUiOverlayStyle.dark
          .copyWith(statusBarColor: Colors.transparent),
      child: Container(
        height:
        preferredSize.height + MediaQuery.of(context).padding.top,
        color: bg,
        child: SafeArea(
          bottom: false,
          child: SizedBox(
            height: AppDimensions.appBarHeight,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: AppDimensions.appBarHorizontalPad,
              ),
              child: Row(
                children: [
                  // ── LEFT: PLUS ICON ─────────────────
                  _AppBarIconButton(
                    onTap: onPlusTap ?? () {},
                    child: Icon(
                      Icons.add,
                      color: iconColor,
                      size: 28,
                    ),
                  ),

                  // ── CENTER: INSTAGRAM TEXT ──────────
                  Expanded(
                    child: Center(
                      child:
                      _InstagramWordmark(color: iconColor),
                    ),
                  ),

                  // ── RIGHT: HEART ICON ───────────────
                  _AppBarIconButton(
                    onTap: onHeartTap ?? () {},
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        _HeartIcon(color: iconColor),
                        if (hasNotification)
                          Positioned(
                            top: -2,
                            right: -3,
                            child: _NotificationDot(
                              borderColor: bg,
                            ),
                          ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

//
// ─────────────────────────────────────────────
// PRIVATE WIDGETS
// ─────────────────────────────────────────────
//

class _AppBarIconButton extends StatelessWidget {
  const _AppBarIconButton({
    required this.child,
    required this.onTap,
  });

  final Widget child;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        onTap();

      },
      behavior: HitTestBehavior.opaque,
      child: const SizedBox(
        width: 44,
        height: 44,
        child: Center(child: IconPlaceholder()),
      ),
    ).replaceChild(child);
  }
}

/// Helper extension to keep SizedBox const
extension on Widget {
  Widget replaceChild(Widget newChild) {
    if (this is SizedBox) {
      final box = this as SizedBox;
      return SizedBox(
        width: box.width,
        height: box.height,
        child: Center(child: newChild),
      );
    }
    return newChild;
  }
}

class IconPlaceholder extends StatelessWidget {
  const IconPlaceholder({super.key});
  @override
  Widget build(BuildContext context) => const SizedBox();
}

class _InstagramWordmark extends StatelessWidget {
  const _InstagramWordmark({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Text(
      'Instagram',
      style: GoogleFonts.grandHotel(
        fontSize: 28,
        fontWeight: FontWeight.w600,
        color: color,
        letterSpacing: 0.5,
        height: 1,
      ),
    );
  }
}

//
// ───────────────── HEART ICON ─────────────────
//

class _HeartIcon extends StatelessWidget {
  const _HeartIcon({required this.color});
  final Color color;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: const Size(26, 26),
      painter: _HeartPainter(color: color),
    );
  }
}

class _HeartPainter extends CustomPainter {
  const _HeartPainter({required this.color});
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    final w = size.width;
    final h = size.height;

    final path = Path()
      ..moveTo(w * 0.50, h * 0.87)
      ..cubicTo(w * 0.12, h * 0.62, w * 0.02, h * 0.38,
          w * 0.18, h * 0.22)
      ..cubicTo(w * 0.30, h * 0.10, w * 0.42, h * 0.13,
          w * 0.50, h * 0.28)
      ..cubicTo(w * 0.58, h * 0.13, w * 0.70, h * 0.10,
          w * 0.82, h * 0.22)
      ..cubicTo(w * 0.98, h * 0.38, w * 0.88, h * 0.62,
          w * 0.50, h * 0.87)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(_HeartPainter old) =>
      old.color != color;
}

//
// ─────────────── NOTIFICATION DOT ─────────────
//

class _NotificationDot extends StatelessWidget {
  const _NotificationDot({required this.borderColor});
  final Color borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 9,
      height: 9,
      decoration: BoxDecoration(
        color: AppColors.notificationDot,
        shape: BoxShape.circle,
        border: Border.all(color: borderColor, width: 1.5),
      ),
    );
  }
}