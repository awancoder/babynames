# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Overview

This is a Flutter application project. It's currently set up as a starter template with a basic counter app that demonstrates state management with `StatefulWidget`.

## Common Commands

### Running and Building

- **Run the app**: `flutter run` (runs on default device/emulator; add `-d <device>` to specify target)
- **Build for web**: `flutter build web`
- **Build for Android**: `flutter build apk`
- **Build for iOS**: `flutter build ios`
- **Build for macOS**: `flutter build macos`
- **Build for Windows**: `flutter build windows`
- **Build for Linux**: `flutter build linux`

### Testing and Analysis

- **Run tests**: `flutter test`
- **Run a specific test**: `flutter test test/widget_test.dart`
- **Static analysis**: `flutter analyze` (runs the Dart analyzer)
- **Check for formatting issues**: `dart format --set-exit-if-changed lib test`
- **Format code**: `dart format -i lib test` (in-place formatting)

### Development

- **Get dependencies**: `flutter pub get`
- **Upgrade dependencies**: `flutter pub upgrade`
- **Check pubspec.lock**: `flutter pub get --offline` (to test offline dependency resolution)

### Hot Reload/Restart

When running via `flutter run`:
- Press `r` to hot reload (fast, keeps app state)
- Press `R` to hot restart (slower, clears state)
- Press `q` to quit

## Project Structure

- **lib/main.dart**: Root entry point, contains `MyApp` (root widget) and `MyHomePage` (home page with counter state)
- **test/widget_test.dart**: Widget tests using `flutter_test`
- **pubspec.yaml**: Dependencies and app metadata (minimal setup currently)
- **analysis_options.yaml**: Dart/Flutter linting rules (uses `package:flutter_lints/flutter.yaml`)
- **android/, ios/, macos/, windows/, linux/, web/**: Platform-specific build configurations

## Key Dependencies

- **flutter**: Core Flutter framework with Material Design
- **cupertino_icons**: iOS-style icons (available but not heavily used)
- **flutter_lints**: Linting rules to encourage best practices

## Architecture Notes

The app follows the standard Flutter starter pattern:
- **MyApp** (`StatelessWidget`): Configures the Material app theme and home page
- **MyHomePage** (`StatefulWidget`): Manages counter state using `setState()`
- Simple counter example for demonstrating state management

When expanding this app, consider:
- Breaking UI into smaller reusable widgets as complexity grows
- Moving business logic out of the main page (state management patterns: Provider, Riverpod, Bloc, etc.)
- Creating a dedicated widgets folder if adding many custom widgets

## Lint Configuration

Uses `package:flutter_lints/flutter.yaml` as the base ruleset. Common rules can be customized in `analysis_options.yaml` (currently mostly defaults).

## Testing

Widget tests are in the `test/` directory. Tests use `WidgetTester` to:
- Pump widgets into the test environment
- Simulate user interactions (taps, scrolls)
- Verify widget state and properties

The baseline test verifies the counter app works end-to-end.
