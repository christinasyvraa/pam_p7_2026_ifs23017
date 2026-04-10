// test/unit/destination_provider_test.dart

import 'dart:io';
import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p7_2026_ifs23017/data/models/api_response_model.dart';
import 'package:pam_p7_2026_ifs23017/data/models/destination_model.dart';
import 'package:pam_p7_2026_ifs23017/data/services/destination_repository.dart';
import 'package:pam_p7_2026_ifs23017/providers/destination_provider.dart';
import 'dart:typed_data';

/// Mock Repository (tidak hit API asli)
class MockDestinationRepository extends DestinationRepository {
  MockDestinationRepository({
    required this.mockDestinations,
    this.shouldFail = false,
  });

  final List<DestinationModel> mockDestinations;
  final bool shouldFail;

  @override
  Future<ApiResponse<List<DestinationModel>>> getDestinations({
    String search = '',
  }) async {
    if (shouldFail) {
      return const ApiResponse(
        success: false,
        message: 'Gagal terhubung ke server.',
      );
    }
    return ApiResponse(
      success: true,
      message: 'OK',
      data: mockDestinations,
    );
  }

  @override
  Future<ApiResponse<String>> createDestination({
    required String nama,
    required String lokasi,
    required String deskripsi,
    File? imageFile,
    Uint8List? imageBytes,
    String imageFilename = 'image.jpg',
  }) async {
    if (shouldFail) {
      return const ApiResponse(
        success: false,
        message: 'Gagal menambahkan data.',
      );
    }
    return const ApiResponse(
      success: true,
      message: 'OK',
      data: 'new-uuid-1234',
    );
  }

  @override
  Future<ApiResponse<void>> deleteDestination(String id) async {
    if (shouldFail) {
      return const ApiResponse(
        success: false,
        message: 'Gagal menghapus data.',
      );
    }
    return const ApiResponse(success: true, message: 'OK');
  }
}

void main() {
  const testDestinations = [
    DestinationModel(
      id: 'uuid-toba',
      nama: 'Danau Toba',
      lokasi: 'Sumatera Utara',
      gambar: 'https://host/static/destinations/toba.png',
      deskripsi: 'desc',
    ),
    DestinationModel(
      id: 'uuid-rajaampat',
      nama: 'Raja Ampat',
      lokasi: 'Papua',
      gambar: 'https://host/static/destinations/rajaampat.png',
      deskripsi: 'desc',
    ),
  ];

  group('DestinationProvider', () {
    late DestinationProvider provider;

    setUp(() {
      provider = DestinationProvider(
        repository: MockDestinationRepository(
          mockDestinations: testDestinations,
        ),
      );
    });

    tearDown(() {
      provider.dispose();
    });

    test('status awal adalah initial', () {
      expect(provider.status, equals(DestinationStatus.initial));
    });

    test('loadDestinations berhasil mengubah status ke success', () async {
      await provider.loadDestinations();
      expect(provider.status, equals(DestinationStatus.success));
      expect(provider.destinations.length, equals(2));
    });

    test('loadDestinations gagal mengubah status ke error', () async {
      provider = DestinationProvider(
        repository: MockDestinationRepository(
          mockDestinations: [],
          shouldFail: true,
        ),
      );

      await provider.loadDestinations();

      expect(provider.status, equals(DestinationStatus.error));
      expect(provider.errorMessage, isNotEmpty);
    });

    test('updateSearchQuery memfilter daftar destination', () async {
      await provider.loadDestinations();

      provider.updateSearchQuery('toba');

      expect(provider.destinations.length, equals(1));
      expect(provider.destinations.first.nama, equals('Danau Toba'));
    });

    test('updateSearchQuery kosong menampilkan semua destination', () async {
      await provider.loadDestinations();

      provider.updateSearchQuery('toba');
      provider.updateSearchQuery('');

      expect(provider.destinations.length, equals(2));
    });

    test('removeDestination berhasil menghapus destination dari list', () async {
      await provider.loadDestinations();

      final success = await provider.removeDestination('uuid-toba');

      expect(success, isTrue);
      expect(
        provider.destinations.any((d) => d.id == 'uuid-toba'),
        isFalse,
      );
    });
  });
}