// stories_tray.dart
// Horizontal story row — pixel-matched to Instagram's feed.
// Height: 104pt (ring 62 + gap 5 + label 13 + top pad 12 + bottom pad 12)

import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_theme_extensions.dart';
import '../model/story_data.dart';
import 'story_item.dart';

class StoriesTray extends StatelessWidget {
  const StoriesTray({
    super.key,
    this.stories,
    this.onStoryTap,
  });

  final List<StoryData>? stories;
  final void Function(int index, StoryData story)? onStoryTap;

  static const double _trayHeight  = 104.0;
  static const double _padH        = 12.0;
  static const double _padV        = 10.0;
  static const double _itemSpacing = 10.0;

  @override
  Widget build(BuildContext context) {
    final ig     = Theme.of(context).extension<InstagramTheme>()!;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final data   = stories ?? _fakeStories();

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          height: _trayHeight,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(
              horizontal: _padH,
              vertical:   _padV,
            ),
            itemCount:        data.length,
            separatorBuilder: (_, __) => const SizedBox(width: _itemSpacing),
            itemBuilder: (ctx, i) => StoryItem(
              data:  data[i],
              ig:    ig,
              onTap: () => onStoryTap?.call(i, data[i]),
            ),
          ),
        ),
      ],
    );
  }

  static List<StoryData> _fakeStories() => const [
    StoryData(username: 'Your Story', isMe: true,  seen: false),
    StoryData(username: 'alex',                    seen: false),
    StoryData(username: 'sara_k',                  seen: false),
    StoryData(username: 'johndoe',                 seen: false),
    StoryData(username: 'travel.ig',               seen: false),
    StoryData(username: 'pixel_art',               seen: false),
    StoryData(username: 'dev_notes',               seen: true),
    StoryData(username: 'sunsets',                 seen: true),
    StoryData(username: 'minimalist',              seen: true),
    StoryData(username: 'coffe_gram',              seen: true),
    StoryData(username: 'flutter.io',              seen: true),
    StoryData(username: 'ui_daily',                seen: true),
  ];
}