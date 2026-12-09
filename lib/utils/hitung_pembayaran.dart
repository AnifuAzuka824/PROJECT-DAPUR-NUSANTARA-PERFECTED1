/// Utilitas perhitungan pembayaran: diskon bertingkat + PPN 5%.
///
/// Aturan diskon (dihitung dari subtotal pesanan):
/// - Subtotal Rp50.000 - Rp250.000  -> diskon 15%
/// - Subtotal Rp600.000 - Rp900.000 -> diskon 40%
/// - Di luar rentang itu           -> tanpa diskon (0%)
///
/// Urutan perhitungan:
/// subtotal -> diskon -> DPP (subtotal - diskon) -> PPN 5% -> total bayar.
/// PPN 5% dihitung dari DPP (subtotal setelah diskon).
class HitungPembayaran {
  HitungPembayaran._();

  /// Rentang diskon 15%.
  static const int diskon15Minimal = 50000;
  static const int diskon15Maksimal = 250000;
  static const int persenDiskon15 = 15;

  /// Rentang diskon 40%.
  static const int diskon40Minimal = 600000;
  static const int diskon40Maksimal = 900000;
  static const int persenDiskon40 = 40;

  /// Tarif PPN.
  static const double tarifPpn = 0.05;

  /// Persentase diskon yang berlaku untuk sebuah subtotal.
  static int persenDiskonDari(int subtotal) {
    final bool dapat15 =
        subtotal >= diskon15Minimal && subtotal <= diskon15Maksimal;
    if (dapat15) {
      return persenDiskon15;
    }

    final bool dapat40 =
        subtotal >= diskon40Minimal && subtotal <= diskon40Maksimal;
    if (dapat40) {
      return persenDiskon40;
    }

    return 0;
  }

  /// Nilai diskon dalam Rupiah.
  static int diskonDari(int subtotal) {
    final int persen = persenDiskonDari(subtotal);
    return (subtotal * persen / 100).round();
  }

  /// DPP (Dasar Pengenaan Pajak) = subtotal setelah dikurangi diskon.
  static int dppDari(int subtotal) => subtotal - diskonDari(subtotal);

  /// PPN 5% dari DPP.
  static int ppnDari(int subtotal) => (dppDari(subtotal) * tarifPpn).round();

  /// Total yang harus dibayar = DPP + PPN.
  static int totalDari(int subtotal) => dppDari(subtotal) + ppnDari(subtotal);
}
