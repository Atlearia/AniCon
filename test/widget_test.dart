// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:con_app/main.dart';

void main() {
  testWidgets('AniCon home renders key sections', (WidgetTester tester) async {
    await tester.pumpWidget(const AniConApp());

    expect(find.text('AniCon by Condex'), findsOneWidget);
    expect(find.text('Browse conventions'), findsOneWidget);
    expect(find.textContaining('Find your next con'), findsOneWidget);
    expect(find.textContaining('convention'), findsWidgets);
  });
}
