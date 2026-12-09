import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../widgets/rincian_row.dart';
import '../models/makanan_model.dart';
import '../utils/format_rupiah.dart';
import '../utils/hitung_pembayaran.dart';
import 'home_controller.dart';
import 'keranjang_controller.dart';

/// Controller halaman detail transaksi satu menu.
///
/// Pengguna memilih jumlah porsi, melihat rincian pembayaran secara langsung
/// (subtotal, diskon 15%/40%, PPN 5%, total bayar), lalu memasukkan menu
/// tersebut ke keranjang belanja.
class TransaksiController extends GetxController {
  final Rxn<MakananModel> makanan = Rxn<MakananModel>();
  final TextEditingController txtJumlah = TextEditingController(text: '1');

  /// Porsi versi reaktif: ikut berubah setiap txtJumlah diedit,
  /// dipakai agar kartu rincian di halaman ter-update otomatis.
  final RxInt porsiLive = 1.obs;

  final KeranjangController keranjang = Get.find<KeranjangController>();

  @override
  void onInit() {
    super.onInit();
    if (Get.isRegistered<HomeController>()) {
      makanan.value = Get.find<HomeController>().makananTerpilih.value;
    }
    txtJumlah.addListener(_sinkronPorsi);
  }

  void _sinkronPorsi() {
    final int? nilai = int.tryParse(txtJumlah.text);
    if (nilai == null || nilai < 1) {
      porsiLive.value = 1;
      return;
    }
    porsiLive.value = nilai;
  }

  int get jumlahPorsi {
    final int? nilai = int.tryParse(txtJumlah.text);
    if (nilai == null || nilai < 1) {
      return 1;
    }
    return nilai;
  }

  int get subtotal {
    final MakananModel? item = makanan.value;
    if (item == null) {
      return 0;
    }
    return item.harga * jumlahPorsi;
  }

  /// Persentase diskon untuk pembelian menu ini sendiri.
  /// Aturannya sama dengan yang dipakai checkout (HitungPembayaran).
  int get persenDiskon => HitungPembayaran.persenDiskonDari(subtotal);

  int get diskon => HitungPembayaran.diskonDari(subtotal);

  /// DPP (Dasar Pengenaan Pajak) = subtotal setelah diskon.
  int get dpp => HitungPembayaran.dppDari(subtotal);

  int get ppn => HitungPembayaran.ppnDari(subtotal);

  int get totalBayar => HitungPembayaran.totalDari(subtotal);

  String get subtotalRupiah => formatRupiah(subtotal);

  String get diskonRupiah => formatRupiah(diskon);

  String get ppnRupiah => formatRupiah(ppn);

  String get totalRupiah => formatRupiah(totalBayar);

  void tambah() {
    txtJumlah.text = (jumlahPorsi + 1).toString();
  }

  void kurangi() {
    int nilai = jumlahPorsi - 1;
    if (nilai < 1) {
      nilai = 1;
    }
    txtJumlah.text = nilai.toString();
  }

  /// Memasukkan menu beserta jumlah porsinya ke keranjang belanja,
  /// lalu kembali ke halaman sebelumnya dengan notifikasi.
  void masukkanKeKeranjang() {
    final MakananModel? item = makanan.value;
    if (item == null) {
      return;
    }

    keranjang.tambah(item, jumlah: jumlahPorsi);

    Get.back();
    Get.snackbar(
      'Keranjang Diperbarui',
      '${item.nama} ($jumlahPorsi porsi) berhasil masuk keranjang.',
      backgroundColor: const Color(0xFF2E7D32),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );
  }

  /// Menampilkan dialog rincian pembayaran untuk menu ini saja.
  void lihatRincian() {
    final MakananModel? item = makanan.value;
    if (item == null) {
      return;
    }

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Rincian Pembayaran'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RincianRow(label: 'Makanan', value: item.nama),
            RincianRow(label: 'Harga', value: formatRupiah(item.harga)),
            RincianRow(label: 'Jumlah', value: '$jumlahPorsi porsi'),
            const Divider(height: 24),
            RincianRow(label: 'Subtotal', value: formatRupiah(subtotal)),
            RincianRow(
              label: 'Diskon ($persenDiskon%)',
              value: '-${formatRupiah(diskon)}',
              warnaNilai: const Color(0xFF2E7D32),
            ),
            RincianRow(label: 'PPN (5%)', value: formatRupiah(ppn)),
            const Divider(height: 24),
            RincianRow(
              label: 'Total Bayar',
              value: formatRupiah(totalBayar),
              tebal: true,
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Tutup')),
        ],
      ),
    );
  }

  @override
  void onClose() {
    txtJumlah.removeListener(_sinkronPorsi);
    txtJumlah.dispose();
    super.onClose();
  }
}
