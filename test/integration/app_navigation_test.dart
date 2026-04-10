// test/integration/app_navigation_test.dart

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p7_2026_ifs23017/app.dart';

void main() {
  group('Navigasi Aplikasi (End-to-End)', () {
    testWidgets('aplikasi berjalan dan menampilkan HomeScreen', (tester) async {
      await tester.pumpWidget(const DelcomPlantsApp());
      await tester.pumpAndSettle();

      expect(find.widgetWithText(AppBar, 'Home'), findsOneWidget);
    });

    testWidgets('navigasi dari Home ke Plants via BottomNav', (tester) async {
      await tester.pumpWidget(const DelcomPlantsApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Plants'));
      await tester.pumpAndSettle();

      expect(find.text('Plants'), findsWidgets);
      expect(find.byIcon(Icons.search), findsOneWidget);
    });

    /// ✅ TAMBAHAN: Destination
    testWidgets('navigasi dari Home ke Destination via BottomNav',
            (tester) async {
          await tester.pumpWidget(const DelcomPlantsApp());
          await tester.pumpAndSettle();

          await tester.tap(find.text('Destination'));
          await tester.pumpAndSettle();

          expect(find.text('Destination'), findsWidgets);
          expect(find.byIcon(Icons.search), findsOneWidget);
        });

    testWidgets('navigasi dari Home ke Profile via BottomNav', (tester) async {
      await tester.pumpWidget(const DelcomPlantsApp());
      await tester.pumpAndSettle();

      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();

      expect(find.text('Tentang Saya'), findsOneWidget);
    });

    testWidgets('toggle dark mode mengubah tema aplikasi', (tester) async {
      await tester.pumpWidget(const DelcomPlantsApp());
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);

      await tester.tap(find.byIcon(Icons.light_mode_outlined));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.dark_mode_outlined), findsOneWidget);
    });

    testWidgets('toggle dark mode tetap aktif saat berpindah halaman',
            (tester) async {
          await tester.pumpWidget(const DelcomPlantsApp());
          await tester.pumpAndSettle();

          await tester.tap(find.byIcon(Icons.light_mode_outlined));
          await tester.pumpAndSettle();

          await tester.tap(find.text('Plants'));
          await tester.pumpAndSettle();

          expect(find.byIcon(Icons.dark_mode_outlined), findsOneWidget);
        });

    testWidgets('pencarian di halaman Plants dapat menemukan tanaman',
            (tester) async {
          await tester.pumpWidget(const DelcomPlantsApp());
          await tester.pumpAndSettle();

          await tester.tap(find.byKey(const Key('Plants')));
          await tester.pumpAndSettle();

          await tester.tap(find.byIcon(Icons.search));
          await tester.pumpAndSettle();

          await tester.enterText(find.byType(TextField), 'Tomat');
          await tester.pumpAndSettle();

          expect(
            find.descendant(
              of: find.byType(ListView),
              matching: find.text('Tomat'),
            ),
            findsOneWidget,
          );
        });

    /// ✅ TAMBAHAN: Search di Destination
    testWidgets('pencarian di halaman Destination dapat menemukan data',
            (tester) async {
          await tester.pumpWidget(const DelcomPlantsApp());
          await tester.pumpAndSettle();

          await tester.tap(find.byKey(const Key('Destination')));
          await tester.pumpAndSettle();

          await tester.tap(find.byIcon(Icons.search));
          await tester.pumpAndSettle();

          await tester.enterText(find.byType(TextField), 'Toba');
          await tester.pumpAndSettle();

          expect(
            find.descendant(
              of: find.byType(ListView),
              matching: find.text('Danau Toba'),
            ),
            findsOneWidget,
          );
        });

    testWidgets('navigasi kembali ke Home dari Plants menggunakan BottomNav',
            (tester) async {
          await tester.pumpWidget(const DelcomPlantsApp());
          await tester.pumpAndSettle();

          await tester.tap(find.byKey(const Key('Plants')));
          await tester.pumpAndSettle();

          await tester.tap(find.text('Home'));
          await tester.pumpAndSettle();

          expect(find.textContaining('Delcom Plants'), findsOneWidget);
        });
  });
}