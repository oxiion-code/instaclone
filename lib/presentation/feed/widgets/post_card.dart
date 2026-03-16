import 'package:flutter/material.dart';
import 'package:instaclone/core/utils/app_snack_bar.dart';
import 'package:instaclone/presentation/feed/widgets/pinch_zoom_overlay.dart';
import 'package:instaclone/presentation/feed/widgets/post_actions.dart';
import '../model/post.dart';

class PostCard extends StatefulWidget {
  final Post post;
  const PostCard({super.key, required this.post});

  @override
  State<PostCard> createState() => _PostCardState();
}

class _PostCardState extends State<PostCard> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  bool _isLiked = false;
  bool _isSaved = false;
  int _likeCount = 0;

  List<String> get _images => [
    'https://picsum.photos/id/${widget.post.id}/800/800',
    'https://picsum.photos/seed/${widget.post.id}a/800/800',
    'https://picsum.photos/seed/${widget.post.id}b/800/800',
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }
  @override
  void initState() {
    super.initState();

    _likeCount =
        (int.tryParse(widget.post.id) ?? 0) * 137 + 842;
  }

  void _showPinchZoom(BuildContext context, String imageUrl) {
    Navigator.of(context).push(
      PageRouteBuilder(
        opaque: false,
        barrierColor: Colors.black87,
        pageBuilder: (_, __, ___) => PinchZoomOverlay(imageUrl: imageUrl),
        transitionDuration: const Duration(milliseconds: 200),
        reverseTransitionDuration: const Duration(milliseconds: 200),
        transitionsBuilder: (_, anim, __, child) =>
            FadeTransition(opacity: anim, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final images = _images;
    final hasMultiple = images.length > 1;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Header ──────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          child: Row(
            children: [
              Stack(
                children: [
                  Container(
                    padding: const EdgeInsets.all(2),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: const LinearGradient(
                        colors: [
                          Color(0xFFF9CE34),
                          Color(0xFFEE2A7B),
                          Color(0xFF6228D7),
                        ],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                    ),
                    child: CircleAvatar(
                      radius: 16,
                      backgroundColor: Colors.white,
                      child: CircleAvatar(
                        radius: 14,
                        backgroundImage: NetworkImage(
                          'https://i.pravatar.cc/100?u=${widget.post.author}',
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.post.author,
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 13.5,
                      ),
                    ),
                    const Text(
                      'New York, United States',
                      style: TextStyle(fontSize: 11.5, color: Colors.black54),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.more_horiz, size: 22),
                onPressed: () {
                  AppSnackBar.showCustom(context, message:"Pretend social media in progress");
                },
              )
            ],
          ),
        ),

        // ── Carousel ─────────────────────────────────────────────
        Stack(
          alignment: Alignment.bottomCenter,
          children: [
            GestureDetector(
              onLongPress: () => _showPinchZoom(context, images[_currentPage]),
              child: SizedBox(
                height: 375,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: images.length,
                  onPageChanged: (i) => setState(() => _currentPage = i),
                  itemBuilder: (_, i) => _ZoomableImage(url: images[i]),
                ),
              ),
            ),
            // Dot indicator
            if (hasMultiple)
              Positioned(
                bottom: 10,
                child: _DotIndicator(
                  count: images.length,
                  current: _currentPage,
                ),
              ),
            // Page counter badge (top-right, Instagram style)
            if (hasMultiple)
              Positioned(
                top: 10,
                right: 12,
                child: Container(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.black54,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    '${_currentPage + 1}/${images.length}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
          ],
        ),

        // ── Action Buttons ───────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
          child: Row(
            children: [
              ActionButton(
                icon: _isLiked ? Icons.favorite : Icons.favorite_border,
                color: _isLiked ? Colors.red : null,
                onTap: () {
                  setState(() {
                    _isLiked = !_isLiked;
                    _likeCount += _isLiked ? 1 : -1;
                  });
                  AppSnackBar.showCustom(context, message:"That one landed ❤️" );
                },
              ),
              const SizedBox(width: 16),
              ActionButton(
                imagePath: "assets/icon/chat.png",
                onTap: () {
                  AppSnackBar.showCustom(context, message:"Your tap has been emotionally acknowledged" );
                },
              ),
              const SizedBox(width: 16),
              ActionButton(
                imagePath: "assets/icon/repost.png",
                onTap: () {
                  AppSnackBar.showCustom(context, message:"You tapped on repost" );
                },
              ),
              const SizedBox(width: 16),
              ActionButton(
                imagePath: "assets/icon/send.png",
                onTap: () {
                  AppSnackBar.showCustom(context, message:"You tapped on send icon" );
                },
              ),
              const Spacer(),
              ActionButton(
                icon: _isSaved ? Icons.bookmark : Icons.bookmark_border,
                onTap: (){
                  setState(() => _isSaved = !_isSaved);
                  AppSnackBar.showCustom(context, message:" Added to your collection");
                      
                },
              ),
            ],
          ),
        ),

        // ── Likes ────────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 6, 14, 2),
          child: Text(
            '$_likeCount likes',
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 13.5,
            ),
          ),
        ),

        // ── Caption ──────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 2, 14, 4),
          child: RichText(
            text: TextSpan(
              style: const TextStyle(color: Colors.black, fontSize: 13.5),
              children: [
                TextSpan(
                  text: '${widget.post.author} ',
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                const TextSpan(
                  text: 'Exploring the world one frame at a time 🌍✨',
                ),
              ],
            ),
          ),
        ),

        // ── Comments preview ─────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 4),
          child: Text(
            'View all 43 comments',
            style: TextStyle(color: Colors.grey[600], fontSize: 13),
          ),
        ),

        // ── Timestamp ────────────────────────────────────────────
        Padding(
          padding: const EdgeInsets.fromLTRB(14, 0, 14, 12),
          child: Text(
            '2 hours ago',
            style: TextStyle(
              color: Colors.grey[500],
              fontSize: 10,
              letterSpacing: 0.4,
            ),
          ),
        ),
      ],
    );
  }
}

// ── Zoomable Image (pinch-to-zoom inline) ───────────────────────
class _ZoomableImage extends StatefulWidget {
  final String url;
  const _ZoomableImage({required this.url});

  @override
  State<_ZoomableImage> createState() => _ZoomableImageState();
}

class _ZoomableImageState extends State<_ZoomableImage>
    with SingleTickerProviderStateMixin {
  late final TransformationController _ctrl;
  late final AnimationController _animCtrl;
  Animation<Matrix4>? _resetAnim;

  @override
  void initState() {
    super.initState();
    _ctrl = TransformationController();
    _animCtrl = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 300),
    )..addListener(() {
      if (_resetAnim != null) _ctrl.value = _resetAnim!.value;
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    _animCtrl.dispose();
    super.dispose();
  }

  void _onInteractionEnd(ScaleEndDetails _) {
    _resetAnim = Matrix4Tween(
      begin: _ctrl.value,
      end: Matrix4.identity(),
    ).animate(CurvedAnimation(parent: _animCtrl, curve: Curves.easeOutCubic));
    _animCtrl.forward(from: 0);
  }

  @override
  Widget build(BuildContext context) {
    return InteractiveViewer(
      transformationController: _ctrl,
      panEnabled: false,
      minScale: 1,
      maxScale: 4,
      onInteractionEnd: _onInteractionEnd,
      child: Image.network(
        widget.url,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        loadingBuilder: (_, child, progress) => progress == null
            ? child
            : Container(
          color: Colors.grey[200],
          child: const Center(child: CircularProgressIndicator(strokeWidth: 2)),
        ),
      ),
    );
  }
}

// ── Dot Indicator ────────────────────────────────────────────────
class _DotIndicator extends StatelessWidget {
  final int count;
  final int current;
  const _DotIndicator({required this.count, required this.current});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(count, (i) {
        final active = i == current;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: active ? 8 : 6,
          height: active ? 8 : 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: active
                ? const Color(0xFF3797EF) // Instagram blue
                : Colors.white.withOpacity(0.7),
            boxShadow: [
              BoxShadow(
                color: Colors.black26,
                blurRadius: active ? 4 : 2,
              )
            ],
          ),
        );
      }),
    );
  }
}

// ── Action Button ────────────────────────────────────────────────
