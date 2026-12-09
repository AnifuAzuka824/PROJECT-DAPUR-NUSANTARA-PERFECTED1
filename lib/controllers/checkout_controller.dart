import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/cart_item_model.dart';
import '../routes.dart';
import '../utils/format_rupiah.dart';
import '../widgets/rincian_row.dart';
import 'keranjang_controller.dart';

/// Controller halaman Checkout.
///
/// Menyajikan rincian seluruh pesanan (harga, jumlah porsi, subtotal,
/// diskon 15%/40%, PPN 5%, total bayar) dan menangani proses bayar.
class CheckoutController extends GetxController {
  final KeranjangController keranjang = Get.find<KeranjangController>();

  bool get kosong => keranjang.kosong;

  List<CartItemModel> get listPesanan => keranjang.listKeranjang;

  int get jumlahBarang => keranjang.jumlahBarang;

  int get totalItem => keranjang.totalItem;

  int get subtotal => keranjang.subtotal;

  int get persenDiskon => keranjang.persenDiskon;

  int get diskon => keranjang.diskon;

  int get dpp => keranjang.dpp;

  int get ppn => keranjang.ppn;

  int get totalBayar => keranjang.totalBayar;

  bool get dapatDiskon => persenDiskon > 0;

  /// Menampilkan dialog rincian pembayaran seluruh pesanan,
  /// lalu konfirmasi "Bayar Sekarang".
  void bayar() {
    if (keranjang.kosong) {
      return;
    }

    Get.dialog(
      AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text('Konfirmasi Pembayaran'),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              for (final CartItemModel item in keranjang.listKeranjang)
                RincianRow(
                  label: item.nama,
                  value: '${item.jumlah} x ${item.hargaRupiah}',
                ),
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
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text('Tutup')),
          FilledButton(
            onPressed: () {
              Get.back();
              _selesaikanPembayaran();
            },
            style: FilledButton.styleFrom(
              backgroundColor: const Color(0xFFE85D3D),
              foregroundColor: Colors.white,
            ),
            child: const Text('Bayar Sekarang'),
          ),
        ],
      ),
    );
  }

  void _selesaikanPembayaran() {
    Get.snackbar(
      'Pembayaran Berhasil',
      'Total ${formatRupiah(totalBayar)} sudah dibayar. Terima kasih!',
      backgroundColor: const Color(0xFF2E7D32),
      colorText: Colors.white,
      snackPosition: SnackPosition.BOTTOM,
      margin: const EdgeInsets.all(16),
      borderRadius: 12,
      duration: const Duration(seconds: 3),
    );

    keranjang.kosongkan();

    // Kembali ke halaman utama: tutup CheckoutPage dan KeranjangPage.
    Get.until((route) => Get.currentRoute == Routes.mainMenu);
  }
}
