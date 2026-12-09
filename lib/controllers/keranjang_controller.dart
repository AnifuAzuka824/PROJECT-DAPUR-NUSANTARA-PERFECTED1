import 'package:get/get.dart';

import '../models/cart_item_model.dart';
import '../models/makanan_model.dart';
import '../utils/format_rupiah.dart';
import '../utils/hitung_pembayaran.dart';

/// Controller keranjang belanja: menyimpan daftar pesanan saja.
///
/// Perhitungan pembayaran (subtotal, diskon 15%/40%, PPN 5%,
/// total bayar) diambil dari [HitungPembayaran] dan proses bayar
/// ditangani CheckoutController di halaman checkout.
class KeranjangController extends GetxController {
  final RxList<CartItemModel> listKeranjang = <CartItemModel>[].obs;

  bool get kosong => listKeranjang.isEmpty;

  /// Total seluruh porsi di keranjang (untuk badge ikon keranjang).
  int get totalItem =>
      listKeranjang.fold(0, (jumlah, item) => jumlah + item.jumlah);

  /// Jumlah baris item di keranjang.
  int get jumlahBarang => listKeranjang.length;

  /// Subtotal = seluruh harga satuan x jumlah porsi.
  int get subtotal =>
      listKeranjang.fold(0, (jumlah, item) => jumlah + item.subtotal);

  String get subtotalRupiah => formatRupiah(subtotal);

  // ---- Rincian pembayaran (aturan ada di HitungPembayaran) ----

  int get persenDiskon => HitungPembayaran.persenDiskonDari(subtotal);

  int get diskon => HitungPembayaran.diskonDari(subtotal);

  /// DPP (Dasar Pengenaan Pajak) = subtotal setelah dikurangi diskon.
  int get dpp => HitungPembayaran.dppDari(subtotal);

  int get ppn => HitungPembayaran.ppnDari(subtotal);

  int get totalBayar => HitungPembayaran.totalDari(subtotal);

  // ---- Aksi keranjang ----

  /// Menambah menu ke keranjang. Jika menu sudah ada, jumlah porsinya
  /// ditambahkan ke baris yang sama.
  void tambah(MakananModel makanan, {int jumlah = 1}) {
    final int index = listKeranjang.indexWhere(
      (item) => item.id == makanan.id,
    );

    if (index >= 0) {
      final CartItemModel itemAda = listKeranjang[index];
      listKeranjang[index] = itemAda.copyWith(jumlah: itemAda.jumlah + jumlah);
    } else {
      listKeranjang.add(
        CartItemModel.fromMakanan(makanan, jumlah: jumlah),
      );
    }
  }

  void tambahJumlah(CartItemModel item) {
    ubahJumlah(item, item.jumlah + 1);
  }

  void kurangiJumlah(CartItemModel item) {
    if (item.jumlah <= 1) {
      hapus(item);
      return;
    }
    ubahJumlah(item, item.jumlah - 1);
  }

  void ubahJumlah(CartItemModel item, int jumlahBaru) {
    if (jumlahBaru < 1) {
      return;
    }
    final int index = listKeranjang.indexWhere(
      (data) => data.id == item.id,
    );

    if (index < 0) {
      return;
    }
    listKeranjang[index] = listKeranjang[index].copyWith(jumlah: jumlahBaru);
  }

  void hapus(CartItemModel item) {
    listKeranjang.removeWhere((data) => data.id == item.id);
  }

  void kosongkan() {
    listKeranjang.clear();
  }
}
