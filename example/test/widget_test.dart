// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter_test/flutter_test.dart';

import 'package:scratch_card_example/main.dart';

void main() {
  testWidgets('Example app loads and opens dialog', (
    WidgetTester tester,
  ) async {
    // Build the example app and trigger a frame.
    await tester.pumpWidget(const ExampleApp());

    // AppBar title is present.
    expect(find.text('Scratch Card Example'), findsOneWidget);

    // The button to open the dialog is present.
    expect(find.text('Open Scratch Card in Dialog'), findsOneWidget);

    // Tap the button and wait for the dialog to appear.
    await tester.tap(find.text('Open Scratch Card in Dialog'));
    await tester.pumpAndSettle();

    // The dialog contains the revealed message text.
    expect(find.text('You won 100 points!'), findsOneWidget);
  });
}
