import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:babynames/main.dart';

void main() {
  testWidgets('Baby Names app loads and displays home screen', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Wait for database to initialize and data to load
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Verify the app title appears
    expect(find.text('Nama Bayi Ku'), findsWidgets);

    // Verify the search bar is present
    expect(find.byIcon(Icons.search), findsOneWidget);

    // Verify bottom navigation bar is visible
    expect(find.byType(NavigationBar), findsOneWidget);

    // Verify both navigation items exist
    expect(find.text('Beranda'), findsOneWidget);
    expect(find.text('Favorit'), findsOneWidget);
  });

  testWidgets('Favorites tab navigation works', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    // Wait for database to initialize and data to load
    await tester.pumpAndSettle(const Duration(seconds: 3));

    // Verify search bar on home screen
    expect(find.byIcon(Icons.search), findsOneWidget);

    // Tap on Favorit tab
    await tester.tap(find.text('Favorit'));
    await tester.pumpAndSettle();

    // Verify we're now on Favorit tab
    expect(find.text('Nama Favorit'), findsOneWidget);
    expect(find.text('Belum ada nama favorit'), findsOneWidget);
  });
}
