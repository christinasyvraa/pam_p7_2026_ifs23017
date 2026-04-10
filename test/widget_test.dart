// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:pam_p7_2026_ifs23017/app.dart';

void main() {
  testWidgets('app menampilkan Home saat pertama dijalankan', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const DelcomPlantsApp());
    await tester.pumpAndSettle();

    expect(find.widgetWithText(AppBar, 'Home'), findsOneWidget);
    expect(find.textContaining('Delcom Plants'), findsOneWidget);
  });
}
