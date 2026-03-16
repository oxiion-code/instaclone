import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

class FeedShimmer extends StatelessWidget {
  const FeedShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final baseColor = isDark ? Colors.grey[800]! : Colors.grey[300]!;
    final highlightColor = isDark ? Colors.grey[700]! : Colors.grey[100]!;

    return Shimmer.fromColors(
      baseColor: baseColor,
      highlightColor: highlightColor,
      child: ListView(
        children: const [
          SizedBox(height: 10),
          _StoriesShimmer(),
          SizedBox(height: 10),
          _PostShimmer(),
          _PostShimmer(),
          _PostShimmer(),
        ],
      ),
    );
  }
}
class _StoriesShimmer extends StatelessWidget {
  const _StoriesShimmer();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 95,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 12),
        scrollDirection: Axis.horizontal,
        itemBuilder: (_, __) => Column(
          children: [
            Container(
              width: 64,
              height: 64,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
            ),
            const SizedBox(height: 6),
            Container(
              width: 50,
              height: 10,
              color: Colors.white,
            ),
          ],
        ),
        separatorBuilder: (_, __) => const SizedBox(width: 12),
        itemCount: 8,
      ),
    );
  }
}
class _PostShimmer extends StatelessWidget {
  const _PostShimmer();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Header
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: Row(
            children: [
              const CircleAvatar(radius: 18, backgroundColor: Colors.white),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(height: 12, width: 120, color: Colors.white),
                    const SizedBox(height: 6),
                    Container(height: 10, width: 80, color: Colors.white),
                  ],
                ),
              ),
              Container(width: 20, height: 20, color: Colors.white),
            ],
          ),
        ),

        // Image placeholder
        Container(
          height: 375,
          width: double.infinity,
          color: Colors.white,
        ),

        // Action buttons row
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
          child: Row(
            children: [
              Container(width: 26, height: 26, color: Colors.white),
              const SizedBox(width: 16),
              Container(width: 26, height: 26, color: Colors.white),
              const SizedBox(width: 16),
              Container(width: 26, height: 26, color: Colors.white),
              const Spacer(),
              Container(width: 26, height: 26, color: Colors.white),
            ],
          ),
        ),

        const SizedBox(height: 10),

        // Likes
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Container(height: 12, width: 100, color: Colors.white),
        ),

        const SizedBox(height: 8),

        // Caption lines
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(height: 12, width: double.infinity, color: Colors.white),
              const SizedBox(height: 6),
              Container(height: 12, width: 220, color: Colors.white),
            ],
          ),
        ),

        const SizedBox(height: 16),
      ],
    );
  }
}