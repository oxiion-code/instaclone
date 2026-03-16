📸 InstaClone — Flutter Instagram Feed UI

A modern Instagram-style feed built with Flutter using clean architecture, BLoC state management, and modular design.
Focuses on smooth UI, scalable structure, and production-ready patterns.
![InstaClone Feed Screenshot](assets/icon/insta.png)

✨ Features

🏠 Home feed with posts & stories

❤️ Like, save, share interactions

🔍 Shimmer loading skeleton

🖼️ Image carousel with page indicators

🔎 Pinch-to-zoom & full-screen preview

🌙 Light & Dark theme support

📱 Responsive Material design

⚡ BLoC state management

🧱 Clean layered architecture

🧠 Architecture Overview

Project follows a feature-first clean structure:
```text
lib/
├── core/
│   ├── theme/
│   │   └── app_theme.dart
│   └── utils/
│       └── app_snack_bar.dart
│
└── presentation/
    └── feed/
        ├── bloc/
        │   ├── feed_bloc.dart
        │   ├── feed_event.dart
        │   └── feed_state.dart
        │
        ├── model/
        │   ├── post.dart
        │   └── story_data.dart
        │
        ├── repositories/
        │   └── post_repository.dart
        │
        ├── screens/
        │   └── home_feed_screen.dart
        │
        └── widgets/
            ├── post_card.dart
            ├── post_actions.dart
            ├── dot_indicator.dart
            ├── pinch_zoom_overlay.dart
            └── bottom_bar.dart
```

Reusable app-wide utilities and configuration.

theme/app_theme.dart
Defines light & dark themes, color schemes, typography.

utils/app_snack_bar.dart
Custom SnackBar helper for consistent feedback messages.

🔹 Data

Reserved for external data sources.

Remote APIs

Local storage

DTOs / mappers

(Current version uses mock data.)

🔹 Presentation → Feed Feature

Complete UI + state management for the home feed.

🧩 BLoC

Handles business logic and state transitions.

FeedBloc — orchestrates feed loading & updates

FeedEvent — user or system actions

FeedState — UI states (loading, loaded, error)

📦 Models

Data structures used by the feed UI.

Post — post content, author, media

StoryData — story avatar + metadata

🗄️ Repository

Abstraction layer between data and UI.

Provides posts & stories

Can switch from mock → API without UI changes

🖥️ Screens

Top-level UI entry points.

HomeFeedScreen — main Instagram-style feed page

🧱 Widgets

Reusable UI components specific to the feed.

PostCard — complete post UI

PostActions — like/comment/share buttons

DotIndicator — carousel page indicator

PinchZoomOverlay — full-screen zoom viewer

BottomBar — navigation bar

🚀 Getting Started
Prerequisites

Flutter SDK ≥ 3.x

Dart ≥ 3.x

Install & Run
git clone <repo-url>
cd instaclone
flutter pub get
flutter run
📦 Dependencies

Key packages used:

flutter_bloc — state management

shimmer — loading skeleton effect

(others as needed)

🧪 Future Improvements

🔗 Backend integration

💬 Comments system

👤 User profiles

🔔 Notifications

🔄 Pagination & caching

🎥 Reels support

📄 License

This project is for educational and demonstration purposes.

💬 Author

Built with Flutter to explore scalable UI architecture and modern mobile patterns.