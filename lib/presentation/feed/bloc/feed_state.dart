import 'package:equatable/equatable.dart';

import '../model/post.dart';

abstract class FeedState extends Equatable {
  const FeedState();

  @override
  List<Object?> get props => [];
}

/// ⏳ First load
class FeedLoading extends FeedState {}

/// 📦 Feed loaded (may still paginate)
class FeedLoaded extends FeedState {
  final List<Post> posts;
  final bool hasReachedEnd;
  final bool isLoadingMore;

  const FeedLoaded({
    required this.posts,
    this.hasReachedEnd = false,
    this.isLoadingMore = false,
  });

  FeedLoaded copyWith({
    List<Post>? posts,
    bool? hasReachedEnd,
    bool? isLoadingMore,
  }) {
    return FeedLoaded(
      posts: posts ?? this.posts,
      hasReachedEnd: hasReachedEnd ?? this.hasReachedEnd,
      isLoadingMore: isLoadingMore ?? this.isLoadingMore,
    );
  }

  @override
  List<Object?> get props => [posts, hasReachedEnd, isLoadingMore];
}

/// ❌ Error state
class FeedError extends FeedState {
  final String message;

  const FeedError(this.message);

  @override
  List<Object?> get props => [message];
}