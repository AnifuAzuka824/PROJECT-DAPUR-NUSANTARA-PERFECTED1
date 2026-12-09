import 'package:flutter_test/flutter_test.dart';

import 'package:aplication_flutter_pas/utils/hitung_pembayaran.dart';

/// Tes perhitungan transaksi: diskon bertingkat (15% dan 40%) + PPN 5%.
void main() {
  group('Diskon bertingkat', () {
    test('subtotal Rp50.000 - Rp250.000 mendapat diskon 15%', () {
      expect(HitungPembayaran.persenDiskonDari(50000), 15);
      expect(HitungPembayaran.persenDiskonDari(100000), 15);
      expect(HitungPembayaran.persenDiskonDari(250000), 15);
    });

    test('subtotal Rp600.000 - Rp900.000 mendapat diskon 40%', () {
      expect(HitungPembayaran.persenDiskonDari(600000), 40);
      expect(HitungPembayaran.persenDiskonDari(750000), 40);
      expect(HitungPembayaran.persenDiskonDari(900000), 40);
    });

    test('subtotal di luar rentang tidak mendapat diskon', () {
      expect(HitungPembayaran.persenDiskonDari(0), 0);
      expect(HitungPembayaran.persenDiskonDari(49999), 0);
      expect(HitungPembayaran.persenDiskonDari(250001), 0);
      expect(HitungPembayaran.persenDiskonDari(599999), 0);
      expect(HitungPembayaran.persenDiskonDari(900001), 0);
    });
  });

  group('PPN 5% dihitung dari DPP (subtotal setelah diskon)', () {
    test('contoh: subtotal Rp100.000 -> diskon 15% -> total Rp89.250', () {
      // diskon 15% dari 100.000 = 15.000
      expect(HitungPembayaran.diskonDari(100000), 15000);
      // DPP = 100.000 - 15.000 = 85.000
      expect(HitungPembayaran.dppDari(100000), 85000);
      // PPN 5% dari 85.000 = 4.250
      expect(HitungPembayaran.ppnDari(100000), 4250);
      // total = 85.000 + 4.250 = 89.250
      expect(HitungPembayaran.totalDari(100000), 89250);
    });

    test('contoh: subtotal Rp700.000 -> diskon 40% -> total Rp441.000', () {
      // diskon 40% dari 700.000 = 280.000 -> DPP 420.000 -> PPN 21.000
      expect(HitungPembayaran.diskonDari(700000), 280000);
      expect(HitungPembayaran.totalDari(700000), 441000);
    });

    test('subtotal tanpa diskon tetap dikenakan PPN 5%', () {
      // 10.000 -> tanpa diskon -> PPN 500 -> total 10.500
      expect(HitungPembayaran.totalDari(10000), 10500);
    });
  });
}
