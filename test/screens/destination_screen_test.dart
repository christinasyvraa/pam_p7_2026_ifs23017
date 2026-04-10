// test/widget/destination_screen_test.dart

import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:pam_p7_2026_ifs23017/core/theme/app_theme.dart';
import 'package:pam_p7_2026_ifs23017/core/theme/theme_notifier.dart';
import 'package:pam_p7_2026_ifs23017/data/models/api_response_model.dart';
import 'package:pam_p7_2026_ifs23017/data/models/destination_model.dart';
import 'package:pam_p7_2026_ifs23017/data/services/destination_repository.dart';
import 'package:pam_p7_2026_ifs23017/features/destination/destination_screen.dart';
import 'package:pam_p7_2026_ifs23017/providers/destination_provider.dart';

class MockDestinationRepository extends DestinationRepository {
  final List<DestinationModel> destinations;

  MockDestinationRepository(this.destinations);

  @override
  Future<ApiResponse<List<DestinationModel>>> getDestinations({
    String search = '',
  }) async =>
      ApiResponse(success: true, message: 'OK', data: destinations);
}

Widget buildDestinationScreenTest(List<DestinationModel> destinations) {
  final notifier = ThemeNotifier(initial: ThemeMode.light);

  final provider = DestinationProvider(
    repository: MockDestinationRepository(destinations),
  );

  final router = GoRouter(
    initialLocation: '/destinations',
    routes: [
      GoRoute(
        path: '/destinations',
        builder: (_, __) => const DestinationScreen(),
      ),
      GoRoute(
        path: '/destinations/:id',
        builder: (_, __) => const SizedBox(),
      ),
      GoRoute(
        path: '/destinations/add',
        builder: (_, __) => const SizedBox(),
      ),
    ],
  );

  return ThemeProvider(
    notifier: notifier,
    child: ChangeNotifierProvider.value(
      value: provider,
      child: MaterialApp.router(
        theme: AppTheme.lightTheme,
        routerConfig: router,
      ),
    ),
  );
}

void main() {
  const testDestinations = [
    DestinationModel(
      id: 'uuid-toba',
      nama: 'Danau Toba',
      lokasi: 'Sumatera Utara',
      gambar: 'https://host/static/destinations/toba.png',
      deskripsi: 'Danau terbesar di Indonesia.',
    ),
    DestinationModel(
      id: 'uuid-rajaampat',
      nama: 'Raja Ampat',
      lokasi: 'Papua',
      gambar: 'https://host/static/destinations/rajaampat.png',
      deskripsi: 'Surga bawah laut.',
    ),
  ];

  group('DestinationScreen', () {
    testWidgets('menampilkan daftar destination dari API', (tester) async {
      await tester.pumpWidget(buildDestinationScreenTest(testDestinations));
      await tester.pumpAndSettle();

      expect(find.text('Danau Toba'), findsOneWidget);
      expect(find.text('Raja Ampat'), findsOneWidget);
    });

    testWidgets('menampilkan pesan kosong ketika tidak ada destination',
            (tester) async {
          await tester.pumpWidget(buildDestinationScreenTest([]));
          await tester.pumpAndSettle();

          expect(find.text('Tidak ada data destination!'), findsOneWidget);
        });

    testWidgets('menampilkan tombol FAB untuk tambah destination',
            (tester) async {
          await tester.pumpWidget(buildDestinationScreenTest(testDestinations));
          await tester.pumpAndSettle();

          expect(find.byType(FloatingActionButton), findsOneWidget);
          expect(find.byIcon(Icons.add), findsOneWidget);
        });

    testWidgets('menampilkan search icon di AppBar', (tester) async {
      await tester.pumpWidget(buildDestinationScreenTest(testDestinations));
      await tester.pumpAndSettle();

      expect(find.byIcon(Icons.search), findsOneWidget);
    });
  });
}