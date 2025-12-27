import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:coach_hany_app/main.dart';

void main() {
  testWidgets('App smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const CoachHanyApp());
    
    // Verify the app renders without error
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
