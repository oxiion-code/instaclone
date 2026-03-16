import 'package:equatable/equatable.dart';

abstract class FeedEvent extends Equatable {
  const FeedEvent();

  @override
  List<Object?> get props => [];
}

/// 🟢 Initial load
class FetchFeed extends FeedEvent {}

/// 🔽 Pagination
class FetchMoreFeed extends FeedEvent {}