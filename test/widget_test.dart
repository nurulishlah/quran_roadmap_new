// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.


import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:quran_roadmap/main.dart';

void main() {
  testWidgets('Quran Roadmap app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const ProviderScope(child: QuranRoadmapApp()));

    // Verify that our app title is present.
    expect(find.text('Quran Roadmap'), findsOneWidget);
    expect(find.text('TRACK YOUR JOURNEY'), findsOneWidget);
    
    // Check for progress text (initial state might be 0/114)
    expect(find.text('Progress'), findsOneWidget);
  });
}
