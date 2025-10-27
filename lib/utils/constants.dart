import 'package:flutter/material.dart';

class AppConstants {
  // App Info
  static const String appName = 'MyTravaly';
  static const String appTagline = 'Find Your Perfect Stay';
  
  // Colors
  static const Color primaryColor = Color(0xFF2196F3);
  static const Color secondaryColor = Color(0xFF03DAC6);
  static const Color errorColor = Color(0xFFB00020);
  static const Color surfaceColor = Color(0xFFFAFAFA);
  
  // Spacing
  static const double paddingSmall = 8.0;
  static const double paddingMedium = 16.0;
  static const double paddingLarge = 24.0;
  static const double paddingXLarge = 32.0;
  
  // Border Radius
  static const double radiusSmall = 4.0;
  static const double radiusMedium = 8.0;
  static const double radiusLarge = 12.0;
  static const double radiusXLarge = 16.0;
  
  // Animation Durations
  static const Duration animationFast = Duration(milliseconds: 200);
  static const Duration animationMedium = Duration(milliseconds: 300);
  static const Duration animationSlow = Duration(milliseconds: 500);
  
  // Debounce Duration
  static const Duration debounceDuration = Duration(milliseconds: 300);
  
  // API
  static const int paginationLimit = 20;
  
  // Placeholder Images
  static const String placeholderImageUrl = 'https://via.placeholder.com/300x200?text=Hotel+Image';
}

class AppStrings {
  // Auth Screen
  static const String welcomeTitle = 'Welcome to ${AppConstants.appName}';
  static const String welcomeSubtitle = AppConstants.appTagline;
  static const String signInWithGoogle = 'Sign in with Google';
  static const String continueAsGuest = 'Continue as Guest';
  static const String termsAndPrivacy = 'By continuing, you agree to our Terms & Privacy Policy';
  
  // Home Screen
  static const String searchHint = 'Search hotels, cities, countries...';
  static const String noHotelsFound = 'No hotels found';
  static const String tryDifferentSearch = 'Try different search terms';
  static const String pullToRefresh = 'Pull to refresh';
  
  // Search Screen
  static const String searchResults = 'Search Results';
  static const String foundHotels = 'Found {count} hotels';
  static const String loadingMore = 'Loading more hotels...';
  static const String noMoreResults = 'No more results';
  
  // Error Messages
  static const String networkError = 'Unable to connect. Check your internet.';
  static const String serverError = 'Something went wrong. Please try again.';
  static const String timeoutError = 'Request timed out. Please retry.';
  static const String unknownError = 'An unexpected error occurred.';
  
  // Common
  static const String retry = 'Retry';
  static const String cancel = 'Cancel';
  static const String ok = 'OK';
  static const String loading = 'Loading...';
  static const String perNight = 'per night';
}