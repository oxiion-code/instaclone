import 'package:flutter_bloc/flutter_bloc.dart';
import '../repositories/post_repository.dart';
import 'feed_event.dart';
import 'feed_state.dart';


class FeedBloc extends Bloc<FeedEvent, FeedState> {
  final PostRepository repository;

  int _page = 1;
  bool _isFetching = false;

  FeedBloc({required this.repository}) : super(FeedLoading()) {
    on<FetchFeed>(_onFetchFeed);
    on<FetchMoreFeed>(_onFetchMoreFeed);
  }

  // ─────────────────────────────────────────────
  // 🟢 Initial Load
  // ─────────────────────────────────────────────
  Future<void> _onFetchFeed(
      FetchFeed event,
      Emitter<FeedState> emit,
      ) async {
    emit(FeedLoading());

    try {
      _page = 1;

      final posts = await repository.fetchPosts(page: _page);

      emit(FeedLoaded(
        posts: posts,
        hasReachedEnd: posts.isEmpty,
      ));
    } catch (e) {
      emit(FeedError(e.toString()));
    }
  }

  // ─────────────────────────────────────────────
  // 🔽 Pagination
  // ─────────────────────────────────────────────
  Future<void> _onFetchMoreFeed(
      FetchMoreFeed event,
      Emitter<FeedState> emit,
      ) async {
    final currentState = state;

    // Guard rails — prevents chaos
    if (currentState is! FeedLoaded) return;
    if (currentState.hasReachedEnd) return;
    if (_isFetching) return;

    _isFetching = true;

    // Show bottom loader without losing posts
    emit(currentState.copyWith(isLoadingMore: true));

    try {
      _page++;

      final newPosts =
      await repository.fetchPosts(page: _page);

      if (newPosts.isEmpty) {
        emit(currentState.copyWith(
          hasReachedEnd: true,
          isLoadingMore: false,
        ));
      } else {
        emit(FeedLoaded(
          posts: [...currentState.posts, ...newPosts],
          hasReachedEnd: false,
          isLoadingMore: false,
        ));
      }
    } catch (e) {
      emit(FeedError(e.toString()));
    }

    _isFetching = false;
  }
}