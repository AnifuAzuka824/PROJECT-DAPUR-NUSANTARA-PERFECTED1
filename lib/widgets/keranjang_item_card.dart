import 'package:flutter/material.dart';

import '../models/cart_item_model.dart';

/// Kartu satu baris item di halaman keranjang belanja.
/// Berisi gambar, nama, harga satuan, stepper jumlah porsi,
/// subtotal item, dan tombol hapus.
class KeranjangItemCard extends StatelessWidget {
  final CartItemModel item;
  final VoidCallback onTambah;
  final VoidCallback onKurangi;
  final VoidCallback onHapus;

  const KeranjangItemCard({
    super.key,
    required this.item,
    required this.onTambah,
    required this.onKurangi,
    required this.onHapus,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 14),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20),
        side: const BorderSide(color: Color(0xFFEDE6DB)),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(14),
              child: Image.asset(
                item.gambar,
                width: 74,
                height: 74,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          item.nama,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1F1B16),
                          ),
                        ),
                      ),
                      InkWell(
                        borderRadius: BorderRadius.circular(10),
                        onTap: onHapus,
                        child: const Padding(
                          padding: EdgeInsets.all(4),
                          child: Icon(
                            Icons.delete_outline,
                            size: 20,
                            color: Color(0xFFB3261E),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 2),
                  Text(
                    '${item.hargaRupiah} / porsi',
                    style: const TextStyle(
                      fontSize: 12,
                      color: Color(0xFF9C948A),
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      _tombolJumlah(Icons.remove, onKurangi),
                      const SizedBox(width: 8),
                      Text(
                        '${item.jumlah}',
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1F1B16),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _tombolJumlah(Icons.add, onTambah),
                      const Spacer(),
                      Text(
                        item.subtotalRupiah,
                        style: const TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFE85D3D),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _tombolJumlah(IconData ikon, VoidCallback aksi) {
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFFF7F3EC),
        borderRadius: BorderRadius.circular(10),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        onTap: aksi,
        child: Padding(
          padding: const EdgeInsets.all(5),
          child: Icon(ikon, size: 18, color: const Color(0xFF1F1B16)),
        ),
      ),
    );
  }
}
