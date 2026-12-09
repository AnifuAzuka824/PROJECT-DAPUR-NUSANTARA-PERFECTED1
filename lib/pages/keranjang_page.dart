import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/keranjang_controller.dart';
import '../routes.dart';
import '../utils/format_rupiah.dart';
import '../widgets/keranjang_item_card.dart';
import '../widgets/rincian_row.dart';

/// Halaman keranjang belanja: daftar semua menu yang dipilih,
/// pengaturan jumlah porsi per menu, ringkasan subtotal, lalu tombol
/// Lanjut ke Checkout untuk melihat diskon, PPN 5%, dan membayar.
class KeranjangPage extends StatelessWidget {
  KeranjangPage({super.key});

  final KeranjangController controller = Get.find<KeranjangController>();

  Widget _bannerDiskon() {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF3E3),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF2B84B)),
      ),
      child: const Row(
        children: [
          Icon(Icons.local_offer_outlined, size: 20, color: Color(0xFFF2B84B)),
          SizedBox(width: 10),
          Expanded(
            child: Text(
              'Diskon 15% untuk subtotal Rp50.000 - Rp250.000, '
              'diskon 40% untuk subtotal Rp600.000 - Rp900.000.',
              style: TextStyle(
                fontSize: 12,
                height: 1.5,
                color: Color(0xFF6B6259),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _kartuRincian() {
    return Card(
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(22),
        side: const BorderSide(color: Color(0xFFEDE6DB)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(
              children: [
                Icon(
                  Icons.calculate_outlined,
                  size: 18,
                  color: Color(0xFFE85D3D),
                ),
                SizedBox(width: 8),
                Text(
                  'Ringkasan Belanja',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1B16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            RincianRow(label: 'Subtotal', value: formatRupiah(controller.subtotal)),
            RincianRow(
              label: 'Diskon (${controller.persenDiskon}%)',
              value: '-${formatRupiah(controller.diskon)}',
              warnaNilai: const Color(0xFF2E7D32),
            ),
            RincianRow(label: 'PPN (5%)', value: formatRupiah(controller.ppn)),
            const Divider(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Total Bayar',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1B16),
                  ),
                ),
                Text(
                  formatRupiah(controller.totalBayar),
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFFE85D3D),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _keranjangKosong() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.shopping_cart_outlined,
              size: 64,
              color: Color(0xFFB0A99F),
            ),
            const SizedBox(height: 16),
            const Text(
              'Keranjang masih kosong',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F1B16),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Yuk pilih menu favoritmu dulu di halaman Home.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: Color(0xFF6B6259),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () => Get.back(),
              icon: const Icon(Icons.restaurant_menu, size: 18),
              label: const Text('Lihat Menu'),
              style: FilledButton.styleFrom(
                backgroundColor: const Color(0xFFE85D3D),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      if (controller.kosong) {
        return Scaffold(
          backgroundColor: const Color(0xFFF7F3EC),
          appBar: AppBar(
            backgroundColor: const Color(0xFF1F1B16),
            foregroundColor: Colors.white,
            elevation: 0,
            title: const Text('Keranjang Belanja'),
          ),
          body: _keranjangKosong(),
        );
      }

      return Scaffold(
        backgroundColor: const Color(0xFFF7F3EC),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1F1B16),
          foregroundColor: Colors.white,
          elevation: 0,
          title: const Text('Keranjang Belanja'),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              _bannerDiskon(),
              for (final item in controller.listKeranjang)
                KeranjangItemCard(
                  item: item,
                  onTambah: () => controller.tambahJumlah(item),
                  onKurangi: () => controller.kurangiJumlah(item),
                  onHapus: () => controller.hapus(item),
                ),
              const SizedBox(height: 2),
              _kartuRincian(),
              const SizedBox(height: 24),
              SizedBox(
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: () => Get.toNamed(Routes.checkout),
                  icon: const Icon(Icons.arrow_forward_rounded, size: 20),
                  label: const Text('Lanjut ke Checkout'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFFE85D3D),
                    foregroundColor: Colors.white,
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16),
                    ),
                    textStyle: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
