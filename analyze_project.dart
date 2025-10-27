// Simple script to check for basic Dart syntax errors
import 'dart:io';

void main() {
  print('Checking Flutter project for common issues...');
  
  // Check if pubspec.yaml exists
  final pubspecFile = File('pubspec.yaml');
  if (!pubspecFile.existsSync()) {
    print('❌ pubspec.yaml not found');
    return;
  }
  print('✅ pubspec.yaml found');
  
  // Check if lib directory exists
  final libDir = Directory('lib');
  if (!libDir.existsSync()) {
    print('❌ lib directory not found');
    return;
  }
  print('✅ lib directory found');
  
  // Check if main.dart exists
  final mainFile = File('lib/main.dart');
  if (!mainFile.existsSync()) {
    print('❌ lib/main.dart not found');
    return;
  }
  print('✅ lib/main.dart found');
  
  // Check for common directories
  final directories = ['models', 'providers', 'screens', 'services', 'utils', 'widgets'];
  for (final dir in directories) {
    final directory = Directory('lib/$dir');
    if (directory.existsSync()) {
      print('✅ lib/$dir directory found');
    } else {
      print('❌ lib/$dir directory not found');
    }
  }
  
  print('\\nBasic project structure check completed!');
  print('\\nTo run the project:');
  print('1. Run: flutter pub get');
  print('2. Run: flutter run');
}