// story_data.dart

class StoryData {
  const StoryData({
    required this.username,
    this.seen = false,
    this.isMe = false,
    this.avatarUrl,
  });

  final String username;
  final bool seen;
  final bool isMe;
  final String? avatarUrl; // null → placeholder
}