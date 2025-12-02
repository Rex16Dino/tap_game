// Basic Flutter widget test for Tap Game

import 'package:flutter_test/flutter_test.dart';
import 'package:tap_game/main.dart';

void main() {
  testWidgets('App loads and shows loading screen', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const TapGameApp());

    // Verify that the loading screen is displayed
    expect(find.text('TAP GAME'), findsOneWidget);
    expect(find.text('Loading... 0%'), findsOneWidget);
  });
}
