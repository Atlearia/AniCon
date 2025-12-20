// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:con_app/main.dart';

void main() {
  testWidgets('AniCon tabs render', (WidgetTester tester) async {
    await tester.pumpWidget(const AniConApp());

    expect(find.text('AniCon · Your cute con companion'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Search'), findsOneWidget);

    await tester.tap(find.text('Search'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Find your next con'), findsOneWidget);
  });
}
