# Zoonify - Local Services Discovery App

A Flutter application for discovering and booking local services, built with Material 3 design, Riverpod state management, and GoRouter navigation.

## Features

✅ **Home Screen** - Search bar, category grid, and nearby businesses
✅ **Search & Discovery** - Filter by keyword, category, and sort by rating/distance  
✅ **Business Details** - Full business profiles with reviews and services
✅ **Booking System** - 3-step appointment booking flow
✅ **Favorites** - Save and manage favorite businesses
✅ **User Profile** - View bookings and app information
✅ **Bottom Navigation** - Persistent navigation across 5 main screens

## Tech Stack

- **Framework**: Flutter (3.0+)
- **State Management**: Riverpod
- **Navigation**: GoRouter
- **UI**: Material 3
- **Mock Data**: In-memory, no backend required

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── app.dart                  # Root app widget
├── routes/
│   └── router.dart          # GoRouter configuration
├── features/
│   ├── home/                # Home screen & providers
│   ├── search/              # Search functionality
│   ├── business/            # Business detail screen
│   ├── booking/             # Booking flow
│   ├── favorites/           # Favorites management
│   └── profile/             # User profile
├── models/
│   ├── business.dart        # Business model
│   ├── review.dart          # Review model
│   └── booking.dart         # Booking model
├── mock_data/
│   ├── mock_businesses.dart # 18 mock businesses
│   └── mock_reviews.dart    # Mock reviews
├── widgets/
│   ├── business_card.dart   # Reusable business card
│   ├── verified_badge.dart  # Verified badge widget
│   ├── rating_display.dart  # Rating stars widget
│   └── main_scaffold.dart   # Bottom navigation
└── utils/
    └── constants.dart       # App constants
```

## Getting Started

### Prerequisites

- Flutter SDK (3.0.0 or higher)
- Dart SDK (2.17.0 or higher)

### Installation

1. **Install dependencies**:
   ```bash
   flutter pub get
   ```

2. **Run the app**:
   ```bash
   # On macOS
   flutter run -d macos
   
   # On Chrome (web)
   flutter run -d chrome
   
   # On connected iOS device/simulator
   flutter run -d ios
   
   # On connected Android device/emulator
   flutter run -d android
   ```

3. **Build for release** (optional):
   ```bash
   flutter build macos
   flutter build web
   flutter build apk
   flutter build ios
   ```

### Development

- **Check for issues**:
  ```bash
  flutter analyze
  ```

- **Format code**:
  ```bash
  dart format lib/
  ```

## App Navigation

- **Home** (`/`) - Main landing page with categories
- **Search** (`/search`) - Search and filter businesses
- **Bookings** (`/bookings`) - View your bookings (via Profile)
- **Favorites** (`/favorites`) - Saved businesses
- **Profile** (`/profile`) - User info and app settings
- **Business Detail** (`/business/:id`) - Full business page
- **Booking** (`/booking/:id`) - Appointment booking

## Mock Data

The app includes 18 pre-populated businesses across 6 categories:
- Plumbers (3)
- Electricians (2)
- Doctors (3)
- Restaurants (4)
- Salons (3)
- Mechanics (3)

All images are sourced from [Picsum Photos](https://picsum.photos) for demonstration purposes.

## State Management

### Providers

- `businessSearchProvider` - Search and filter logic
- `favoritesProvider` - Favorite businesses management
- `bookingsProvider` - User appointments
- `routerProvider` - Navigation state

## UI Highlights

- **Material 3** design system with modern theming
- **Responsive** layouts for various screen sizes
- **Smooth animations** and transitions
- **Empty states** for better UX
- **Image error handling** with fallbacks

## Notes

- No backend or authentication required
- All data is stored in memory (resets on app restart)
- Phone and chat actions show snackbar notifications
- Booking dates can be selected up to 90 days in advance

## License

This project is a demonstration application built for educational purposes.
