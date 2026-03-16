import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:instaclone/presentation/feed/widgets/bottom_bar.dart';

import 'package:instaclone/presentation/feed/widgets/top_bar.dart';
import '../../../core/utils/app_snack_bar.dart';
import '../repositories/post_repository.dart';
import '../widgets/shimmer_post.dart';
import '../widgets/stories_tray.dart';

import '../bloc/feed_bloc.dart';
import '../bloc/feed_event.dart';
import '../bloc/feed_state.dart';
import '../widgets/post_card.dart';

class HomeFeedScreen extends StatelessWidget {
  const HomeFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => FeedBloc(
        repository: PostRepository(),
      )..add(FetchFeed()), // 🟢 start loading
      child: const _HomeFeedView(),
    );
  }
}
class _HomeFeedView extends StatelessWidget {
  const _HomeFeedView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: HomeAppBar(
        hasNotification: true,
        onHeartTap: () {
          AppSnackBar.showCustom(context, message:"It's not real, sir 😌" );
        },
      ),
      bottomNavigationBar: InstagramBottomNavBar(),

      body: BlocBuilder<FeedBloc, FeedState>(
        builder: (context, state) {

          // ⏳ First load
          if (state is FeedLoading) {
            return const FeedShimmer();
          }

          if (state is FeedError) {
            return Center(child: Text(state.message));
          }

          // 📦 Loaded
          if (state is FeedLoaded) {
            final posts = state.posts;

            return ListView.builder(
              itemCount:
              posts.length +
                  1 + // stories tray
                  (state.isLoadingMore ? 1 : 0),

              itemBuilder: (context, index) {

                // ⭐ Stories at top
                if (index == 0) {
                  return Column(
                    children: const [
                      StoriesTray(),
                    ],
                  );
                }

                final postIndex = index - 1;

                // 🔽 Trigger pagination
                if (postIndex >= posts.length - 2) {
                  context
                      .read<FeedBloc>()
                      .add(FetchMoreFeed());
                }

                // Bottom loader
                if (postIndex >= posts.length) {
                  return const Padding(
                    padding: EdgeInsets.all(16),
                    child: Center(
                      child: CircularProgressIndicator(),
                    ),
                  );
                }

                final post = posts[postIndex];

                return PostCard(post: post);
              },
            );
          }

          return const SizedBox.shrink();
        },
      ),
    );
  }
}
