import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/checkout_controller.dart';
import '../routes.dart';
import '../utils/format_rupiah.dart';
import '../widgets/banner_judul.dart';
import '../widgets/rincian_row.dart';

/// Halaman Checkout: ringkasan seluruh pesanan (harga pesanan dan jumlah
/// porsi tiap menu, subtotal), rincian pembayaran (diskon 15%/40% dan
/// PPN 5%), lalu tombol Bayar Sekarang.
class CheckoutPage extends StatelessWidget {
  CheckoutPage({super.key});

  final CheckoutController controller = Get.put(CheckoutController());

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
              'diskon 40% untuk subtotal Rp600.000 - Rp900.000. '
              'PPN 5% dihitung dari subtotal setelah diskon.',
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

  Widget _kartuPesanan() {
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
                  Icons.receipt_long_outlined,
                  size: 18,
                  color: Color(0xFFE85D3D),
                ),
                SizedBox(width: 8),
                Text(
                  'Rincian Pesanan',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1B16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            for (final item in controller.listPesanan)
              RincianRow(
                label: item.nama,
                value: '${item.jumlah} x ${item.hargaRupiah}',
              ),
            const Divider(height: 24),
            RincianRow(
              label: 'Jumlah Porsi',
              value: '${controller.totalItem} porsi',
            ),
            RincianRow(
              label: 'Subtotal',
              value: formatRupiah(controller.subtotal),
              tebal: true,
            ),
          ],
        ),
      ),
    );
  }

  Widget _kartuPembayaran() {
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
                  'Rincian Pembayaran',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1F1B16),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            RincianRow(
              label: 'Subtotal',
              value: formatRupiah(controller.subtotal),
            ),
            RincianRow(
              label: 'Diskon (${controller.persenDiskon}%)',
              value: '-${formatRupiah(controller.diskon)}',
              warnaNilai: const Color(0xFF2E7D32),
            ),
            RincianRow(
              label: 'PPN (5%)',
              value: formatRupiah(controller.ppn),
            ),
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

  Widget _checkoutKosong() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.receipt_long_outlined,
              size: 64,
              color: Color(0xFFB0A99F),
            ),
            const SizedBox(height: 16),
            const Text(
              'Belum ada pesanan',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1F1B16),
              ),
            ),
            const SizedBox(height: 6),
            const Text(
              'Isi keranjang dulu dengan menu favoritmu di halaman Home.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                height: 1.5,
                color: Color(0xFF6B6259),
              ),
            ),
            const SizedBox(height: 20),
            FilledButton.icon(
              onPressed: () => Get.offNamed(Routes.mainMenu),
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
            title: const Text('Checkout'),
          ),
          body: _checkoutKosong(),
        );
      }

      return Scaffold(
        backgroundColor: const Color(0xFFF7F3EC),
        appBar: AppBar(
          backgroundColor: const Color(0xFF1F1B16),
          foregroundColor: Colors.white,
          elevation: 0,
          title: const Text('Checkout'),
        ),
        body: SafeArea(
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              const BannerJudul(
                judul: 'Checkout Pesanan',
                subjudul:
                    'Periksa pesananmu, nikmati diskon otomatis, lalu selesaikan pembayaran.',
                ikon: Icons.shopping_bag_outlined,
              ),
              _bannerDiskon(),
              _kartuPesanan(),
              const SizedBox(height: 16),
              _kartuPembayaran(),
              const SizedBox(height: 24),
              SizedBox(
                height: 54,
                child: ElevatedButton.icon(
                  onPressed: controller.bayar,
                  icon: const Icon(Icons.payment_outlined, size: 20),
                  label: const Text('Bayar Sekarang'),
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
