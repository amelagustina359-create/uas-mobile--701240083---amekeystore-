
import 'produk.dart';

/// Satu baris di keranjang: produk + warna + bentuk + jumlah.
class KeranjangItem {
  KeranjangItem({
    required this.produk,
    required this.warna,
    this.bentuk,
    this.jumlah = 1,
  });

  final Produk produk;
  final String warna;
  final String? bentuk;
  int jumlah;

  int get subtotal => produk.harga * jumlah;

  /// Dua baris dianggap sama bila produk, warna, dan bentuknya sama.
  String get kunci => '${produk.id}|$warna|${bentuk ?? ''}';

  /// Mengubah item keranjang menjadi data JSON.
  Map<String, dynamic> toJson() {
    return {
      'produk': produk.toJson(),
      'warna': warna,
      'bentuk': bentuk,
      'jumlah': jumlah,
    };
  }

  /// Membaca kembali item keranjang dari data JSON.
  factory KeranjangItem.fromJson(Map<String, dynamic> json) {
    return KeranjangItem(
      produk: Produk.fromJson(
        Map<String, dynamic>.from(json['produk'] as Map),
      ),
      warna: json['warna'] as String? ?? '',
      bentuk: json['bentuk'] as String?,
      jumlah: (json['jumlah'] as num?)?.toInt() ?? 1,
    );
  }
}
