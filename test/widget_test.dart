import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:the_food_stories/main.dart';

void main() {
  testWidgets('App load test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}

