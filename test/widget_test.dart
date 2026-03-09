import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:triviax/main.dart';

void main() {
  testWidgets('TriviaX app loads', (WidgetTester tester) async {
    // This test just verifies the app builds without crashing
    await tester.pumpWidget(const TriviaXApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
