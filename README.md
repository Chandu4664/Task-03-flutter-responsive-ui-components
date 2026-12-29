# Responsive Mobile UI & Custom Component Architecture

A multi-screen **Flutter (Material 3)** mobile application demonstrating custom reusable widgets, global Light/Dark theme tokens, adaptive layouts using `MediaQuery` and `LayoutBuilder`, smooth page transitions, and micro-interactions.

## Screens Included
1. **Onboarding** (`lib/screens/onboarding_screen.dart`) — Adaptive hero layout with animated page indicators and smooth transition into the main shell.
2. **Home Feed** (`lib/screens/home_feed_screen.dart`) — Responsive `LayoutBuilder` grid (1 column on narrow phones, 2 on large phones/foldables, 3 on tablets) with interactive category chips and custom cards.
3. **Item Details** (`lib/screens/item_details_screen.dart`) — Hero image/badge transition, adaptive split layout for wide screens, animated favorite toggle, and quantity/action micro-interactions.
4. **User Profile** (`lib/screens/user_profile_screen.dart`) — Live **Light / Dark Mode** theme switch, responsive stats grid, and preference tiles.

## Architecture (`lib/`)
```text
lib/
├── main.dart                     # App root, ThemeMode controller, navigation shell
├── theme/
│   └── app_theme.dart            # Global color, spacing, radius & typography tokens (Light & Dark)
├── utils/
│   ├── responsive.dart           # MediaQuery & LayoutBuilder breakpoint helpers
│   └── page_transitions.dart     # Custom fade + slide PageRouteBuilder transitions
├── models/
│   └── feed_item.dart            # Immutable FeedItem model
├── data/
│   └── mock_items.dart           # Sample feed records
├── widgets/
│   ├── custom_button.dart        # Animated press-scale CTA button
│   ├── feed_card.dart            # Reusable responsive card with Hero & favorite toggle
│   └── theme_toggle_tile.dart    # Animated Light/Dark mode switch component
└── screens/
    ├── onboarding_screen.dart
    ├── home_feed_screen.dart
    ├── item_details_screen.dart
    └── user_profile_screen.dart
```

## How to Run
```bash
flutter pub get
flutter run
```
Test responsiveness by resizing the emulator/window across **narrow phone (< 400dp)**, **large phone/foldable (600dp)**, and **tablet (840dp+)**, and toggle **Dark Mode** from the top bar or **User Profile** screen.

## Screenshots Proof
Drop your captured screenshots into `screenshots/` using these names:
- `01-onboarding-light.png`
- `02-home-feed-narrow.png`
- `03-home-feed-tablet-dark.png`
- `04-item-details.png`
- `05-user-profile-theme-switch.png`
