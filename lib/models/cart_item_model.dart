import '../utils/format_rupiah.dart';
import 'makanan_model.dart';

/// Satu baris item di dalam keranjang belanja.
/// Berasal dari [MakananModel] yang dipilih di halaman Home,
/// lalu menyimpan jumlah porsi yang dibeli.
class CartItemModel {
  final int id;
  final String nama;
  final int harga;
  final String gambar;
  final int jumlah;

  const CartItemModel({
    required this.id,
    required this.nama,
    required this.harga,
    required this.gambar,
    required this.jumlah,
  });

  factory CartItemModel.fromMakanan(
    MakananModel makanan, {
    int jumlah = 1,
  }) {
    return CartItemModel(
      id: makanan.id,
      nama: makanan.nama,
      harga: makanan.harga,
      gambar: makanan.gambar,
      jumlah: jumlah,
    );
  }

  CartItemModel copyWith({int? jumlah}) {
    return CartItemModel(
      id: id,
      nama: nama,
      harga: harga,
      gambar: gambar,
      jumlah: jumlah ?? this.jumlah,
    );
  }

  /// Harga total item ini: harga satuan x jumlah porsi.
  int get subtotal => harga * jumlah;

  String get hargaRupiah => formatRupiah(harga);

  String get subtotalRupiah => formatRupiah(subtotal);
}
