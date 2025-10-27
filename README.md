# MyTravaly - Flutter Hotel Booking App

A comprehensive Flutter application for hotel booking with Google Sign-In authentication and real-time search functionality.

## Features

### 🔐 Authentication
- Google Sign-In integration
- Guest mode support
- Persistent user sessions
- Elegant sign-in UI with animations

### 🏨 Hotel Management
- Browse hotel listings
- Real-time search with debouncing
- Infinite scroll pagination
- Pull-to-refresh functionality
- Cached image loading

### 🎨 UI/UX
- Material Design 3
- Smooth animations and transitions
- Shimmer loading effects
- Error handling with retry options
- Responsive design

## Tech Stack

- **Framework**: Flutter (latest stable)
- **State Management**: Provider
- **HTTP Client**: Dio
- **Authentication**: google_sign_in
- **Image Caching**: cached_network_image
- **Loading Effects**: shimmer
- **Animations**: animations package
- **Local Storage**: shared_preferences

## Project Structure

```
lib/
├── models/           # Data models
│   ├── api_response.dart
│   ├── hotel.dart
│   ├── search_response.dart
│   └── user.dart
├── providers/        # State management
│   ├── auth_provider.dart
│   └── hotel_provider.dart
├── screens/          # UI screens
│   ├── auth_screen.dart
│   ├── home_screen.dart
│   └── search_results_screen.dart
├── services/         # API and business logic
│   ├── api_service.dart
│   └── auth_service.dart
├── utils/            # Utilities and constants
│   ├── constants.dart
│   └── debouncer.dart
├── widgets/          # Reusable widgets
│   ├── error_widget.dart
│   ├── hotel_card.dart
│   └── shimmer_loading.dart
└── main.dart         # App entry point
```

## API Integration

The app integrates with the MyTravaly API:

- **Base URL**: `https://api.mytravaly.com/public/v1/`
- **Auth Token**: `71523fdd8d26f585315b4233e39d9263`
- **Endpoints**:
  - `GET /hotels` - Fetch all hotels
  - `POST /search-hotels` - Search hotels with pagination

### API Response Format

```json
{
  "status": true,
  "message": "Success message",
  "responseCode": 200,
  "data": {
    // Response data here
  }
}
```

## Setup Instructions

### Prerequisites

- Flutter SDK (latest stable version)
- Dart SDK
- Android Studio / VS Code
- Android device or emulator

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter_login_app
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Configure Google Sign-In**
   
   For Android:
   - Go to [Google Cloud Console](https://console.cloud.google.com/)
   - Create a new project or select existing one
   - Enable Google Sign-In API
   - Create OAuth 2.0 credentials for Android
   - Download `google-services.json`
   - Place it in `android/app/` directory
   - Update `android/app/build.gradle.kts` to include Google services plugin

   For iOS:
   - Create iOS OAuth client in Google Cloud Console
   - Download `GoogleService-Info.plist`
   - Add it to `ios/Runner/` directory
   - Update `ios/Runner/Info.plist` with URL scheme

4. **Run the app**
   ```bash
   flutter run
   ```

## Key Features Implementation

### 🔍 Search Functionality
- **Debounced Search**: 300ms delay to prevent excessive API calls
- **Local Filtering**: Real-time filtering on home page
- **API Search**: Server-side search with pagination on search results page

### 📱 Responsive Design
- **Adaptive Layouts**: Works on different screen sizes
- **Material Design 3**: Modern UI components
- **Smooth Animations**: Page transitions and loading states

### 🚀 Performance Optimizations
- **Image Caching**: Cached network images with fallbacks
- **Lazy Loading**: Efficient list rendering
- **Debounced Input**: Prevents excessive API calls
- **Error Boundaries**: Graceful error handling

### 🎯 User Experience
- **Loading States**: Shimmer effects and progress indicators
- **Error Handling**: User-friendly error messages with retry options
- **Pull-to-Refresh**: Easy data refresh mechanism
- **Infinite Scroll**: Seamless pagination

## Screen Specifications

### 1. Authentication Screen
- Hero section with app branding
- Google Sign-In button with loading states
- Guest mode option
- Smooth animations and transitions

### 2. Home Screen
- Search bar with debounced input
- Hotel list with cached images
- Pull-to-refresh functionality
- User profile integration

### 3. Search Results Screen
- Paginated search results
- Infinite scroll loading
- Search query modification
- Loading and error states

## Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  cupertino_icons: ^1.0.8
  dio: ^5.9.0
  provider: ^6.1.2
  google_sign_in: ^6.2.1
  cached_network_image: ^3.4.1
  shimmer: ^3.0.0
  flutter_svg: ^2.0.10+1
  animations: ^2.0.11
  shared_preferences: ^2.3.2
```

## Development Notes

### State Management
- Uses Provider pattern for state management
- Separate providers for authentication and hotel data
- Reactive UI updates based on state changes

### Error Handling
- Comprehensive error handling for network requests
- User-friendly error messages
- Retry mechanisms for failed operations

### Performance
- Efficient list rendering with ListView.builder
- Image caching to reduce network requests
- Debounced search to optimize API usage

## Future Enhancements

- [ ] Hotel details page
- [ ] Booking functionality
- [ ] Favorites/Wishlist
- [ ] Filter and sort options
- [ ] Offline support
- [ ] Push notifications
- [ ] User reviews and ratings

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Support

For support and questions, please open an issue in the repository or contact the development team.