import 'package:flutter/material.dart';

import '../models/makanan_model.dart';

class MakananCard extends StatelessWidget {
  final MakananModel makanan;
  final VoidCallback onTap;

  /// Aksi saat tombol keranjang ditekan. Jika null, tombol tidak tampil.
  final VoidCallback? onKeranjang;

  const MakananCard({
    super.key,
    required this.makanan,
    required this.onTap,
    this.onKeranjang,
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
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14),
                child: Image.asset(
                  makanan.gambar,
                  width: 86,
                  height: 86,
                  fit: BoxFit.cover,
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      makanan.nama,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1F1B16),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      makanan.deskripsi,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: Color(0xFF6B6259),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Text(
                          makanan.hargaRupiah,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFE85D3D),
                          ),
                        ),
                        const Spacer(),
                        if (onKeranjang != null)
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: const Color(0xFFE85D3D),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12),
                              onTap: onKeranjang,
                              child: const Icon(
                                Icons.add_shopping_cart_outlined,
                                size: 19,
                                color: Colors.white,
                              ),
                            ),
                          )
                        else
                          const Icon(
                            Icons.chevron_right,
                            color: Color(0xFFB0A99F),
                          ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
