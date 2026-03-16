import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_dimensions.dart';
import '../../../core/theme/app_theme_extensions.dart';
import '../model/story_data.dart';

class StoryItem extends StatelessWidget {
  const StoryItem({
    super.key,
    required this.data,
    required this.ig,
    this.onTap,
  });

  final StoryData data;
  final InstagramTheme ig;
  final VoidCallback? onTap;

  static const double _itemWidth    = 72.0;
  static const double _ringOuter    = 62.0;
  static const double _ringStroke   = 2.5;
  static const double _gapWidth     = 3.0;
  static const double _avatarInner  = 51.0; // 62 - 2*(2.5+3) = 51
  static const double _badgeSize    = 20.0;
  static const double _badgeBorder  = 2.0;
  static const double _labelSpacing = 5.0;

  @override
  Widget build(BuildContext context) {
    final bg = Theme.of(context).scaffoldBackgroundColor;

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: _itemWidth,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [

            // ── Ring + avatar ───────────────────────────────
            SizedBox(
              width:  _ringOuter,
              height: _ringOuter,
              child: Stack(
                clipBehavior: Clip.none,
                children: [
                  // Gradient / grey ring via CustomPainter
                  CustomPaint(
                    size: const Size(_ringOuter, _ringOuter),
                    painter: _RingPainter(
                      seen:        data.seen,
                      strokeWidth: _ringStroke,
                      seenColor:   ig.storyRingSeenColor,
                    ),
                    child: Center(
                      // White/bg gap ring
                      child: Container(
                        width:  _avatarInner + _gapWidth * 2,
                        height: _avatarInner + _gapWidth * 2,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: bg,
                        ),
                        child: Center(
                          child: _Avatar(
                            size:      _avatarInner,
                            ig:        ig,
                            avatarUrl: data.avatarUrl,
                          ),
                        ),
                      ),
                    ),
                  ),

                  // Blue + add badge — "Your Story" only
                  if (data.isMe)
                    Positioned(
                      bottom: -1,
                      right:  -1,
                      child: _AddBadge(
                        size:        _badgeSize,
                        borderWidth: _badgeBorder,
                        borderColor: bg,
                      ),
                    ),
                ],
              ),
            ),

            SizedBox(height: _labelSpacing),

            // ── Username ────────────────────────────────────
            Text(
              data.username,
              maxLines:  1,
              overflow:  TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize:   11,
                fontWeight: FontWeight.w400,
                color:      ig.textSecondary,
                height:     1.2,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ─────────────────────────────────────────────────────────────
// Gradient ring painter
// ─────────────────────────────────────────────────────────────
class _RingPainter extends CustomPainter {
  const _RingPainter({
    required this.seen,
    required this.strokeWidth,
    required this.seenColor,
  });

  final bool   seen;
  final double strokeWidth;
  final Color  seenColor;

  // Instagram's exact 5-stop gradient
  static const _gradientColors = [
    Color(0xFFFCAF45), // yellow         (bottom-left start)
    Color(0xFFF77737), // orange
    Color(0xFFE1306C), // pink-red
    Color(0xFFC13584), // magenta
    Color(0xFF833AB4), // purple         (top-right end)
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final paint = Paint()
      ..strokeWidth = strokeWidth
      ..style       = PaintingStyle.stroke
      ..strokeCap   = StrokeCap.round;

    if (seen) {
      paint.color = seenColor;
    } else {
      paint.shader = const LinearGradient(
        colors: _gradientColors,
        begin:  Alignment.bottomLeft,
        end:    Alignment.topRight,
      ).createShader(
        Rect.fromCircle(center: center, radius: radius),
      );
    }

    canvas.drawCircle(center, radius, paint);
  }

  @override
  bool shouldRepaint(_RingPainter old) =>
      old.seen != seen ||
          old.strokeWidth != strokeWidth ||
          old.seenColor != seenColor;
}

// ─────────────────────────────────────────────────────────────
// Avatar
// ─────────────────────────────────────────────────────────────
class _Avatar extends StatelessWidget {
  const _Avatar({
    required this.size,
    required this.ig,
    this.avatarUrl,
  });

  final double size;
  final InstagramTheme ig;
  final String? avatarUrl;

  @override
  Widget build(BuildContext context) {
    return Container(
      width:       size,
      height:      size,
      clipBehavior: Clip.antiAlias,
      decoration:  BoxDecoration(
        shape: BoxShape.circle,
        color: ig.placeholderColor,
      ),
      child: avatarUrl != null
          ? Image.network(
        avatarUrl!,
        fit:    BoxFit.cover,
        width:  size,
        height: size,
        errorBuilder: (_, __, ___) => _PlaceholderIcon(size: size),
      )
          : _PlaceholderIcon(size: size),
    );
  }
}

class _PlaceholderIcon extends StatelessWidget {
  const _PlaceholderIcon({required this.size});
  final double size;

  @override
  Widget build(BuildContext context) {
    return Icon(
      Icons.person_rounded,
      size:  size * 0.55,
      color: Colors.grey.shade400,
    );
  }
}

class _AddBadge extends StatelessWidget {
  const _AddBadge({
    required this.size,
    required this.borderWidth,
    required this.borderColor,
  });

  final double size;
  final double borderWidth;
  final Color  borderColor;

  @override
  Widget build(BuildContext context) {
    return Container(
      width:  size,
      height: size,
      decoration: BoxDecoration(
        color:  AppColors.primary,
        shape:  BoxShape.circle,
        border: Border.all(color: borderColor, width: borderWidth),
      ),
      child: Icon(
        Icons.add_rounded,
        size:  size * 0.65,
        color: Colors.white,
      ),
    );
  }
}