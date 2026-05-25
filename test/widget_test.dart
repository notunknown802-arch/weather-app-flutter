// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:weather_app/main.dart';

void main() {
  testWidgets('Weather App smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const WeatherApp());

    // Verify that our app starts with the correct title.
    expect(find.text('Weather AI App'), findsOneWidget);

    // Verify that the city input field is present.
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Enter city name'), findsOneWidget);

    // Verify that the search icon is present.
    expect(find.byIcon(Icons.search), findsOneWidget);
  });
}
 sa