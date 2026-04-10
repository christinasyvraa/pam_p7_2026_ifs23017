// test/unit/destination_model_test.dart

import 'package:flutter_test/flutter_test.dart';
import 'package:pam_p7_2026_ifs23017/data/models/destination_model.dart';

void main() {
  group('DestinationModel', () {
    const uuid = '550e8400-e29b-41d4-a716-446655440000';

    const destination = DestinationModel(
      id: uuid,
      nama: 'Danau Toba',
      lokasi: 'Sumatera Utara',
      gambar:
      'https://pam-2026-p4-ifs23017-be.delcom.org:8080/static/destinations/uuid.png',
      pathGambar: 'uploads/destinations/uuid.png',
      deskripsi: 'Danau vulkanik terbesar di Indonesia.',
    );

    test('membuat objek dengan semua field yang benar', () {
      expect(destination.id, equals(uuid));
      expect(destination.nama, equals('Danau Toba'));
      expect(destination.lokasi, equals('Sumatera Utara'));
      expect(destination.gambar, contains('/static/destinations/'));
    });

    test('fromJson memetakan field dengan benar', () {
      final json = {
        'id': uuid,
        'nama': 'Danau Toba',
        'lokasi': 'Sumatera Utara',
        'gambar':
        'https://pam-2026-p4-ifs23017-be.delcom.org:8080/static/destinations/uuid.png',
        'pathGambar': 'uploads/destinations/uuid.png',
        'deskripsi': 'Danau vulkanik terbesar di Indonesia.',
      };

      final result = DestinationModel.fromJson(json);

      expect(result.id, equals(uuid));
      expect(result.nama, equals('Danau Toba'));
      expect(result.lokasi, equals('Sumatera Utara'));
      expect(result.deskripsi,
          equals('Danau vulkanik terbesar di Indonesia.'));
      expect(result.gambar, contains('http'));
    });

    test('copyWith mengubah hanya field yang diberikan', () {
      final updated = destination.copyWith(nama: 'Raja Ampat');

      expect(updated.nama, equals('Raja Ampat'));
      expect(updated.id, equals(destination.id));
      expect(updated.lokasi, equals(destination.lokasi));
    });

    test('dua objek dengan UUID yang sama dianggap equal', () {
      const other = DestinationModel(
        id: uuid,
        nama: 'Tempat Berbeda',
        lokasi: 'Lokasi Lain',
        gambar: 'https://example.com/lain.jpg',
        deskripsi: '-',
      );

      expect(destination, equals(other));
    });

    test('toString menampilkan id dan nama destination', () {
      expect(destination.toString(), contains('Danau Toba'));
      expect(destination.toString(), contains(uuid));
    });
  });
}