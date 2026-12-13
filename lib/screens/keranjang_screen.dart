import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/keranjang_item.dart';
import '../providers/keranjang_provider.dart';
import '../utils/app_theme.dart';
import '../utils/format.dart';
import '../widgets/gambar_produk.dart';
import '../widgets/halaman_scaffold.dart';
import 'checkout_screen.dart';

/// Isi keranjang: ubah jumlah, hapus, lalu lanjut ke checkout.
class KeranjangScreen extends StatelessWidget {
  const KeranjangScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return HalamanScaffold(
      appBar: AppBar(title: const Text('Keranjang')),
      body: Consumer<KeranjangProvider>(
        builder: (context, keranjang, _) {
          // Tunggu sampai data Firestore selesai dimuat.
          if (keranjang.sedangMemuat) {
            return const Center(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CircularProgressIndicator(color: warnaUtama),
                  SizedBox(height: 12),
                  Text('Memuat keranjang...'),
                ],
              ),
            );
          }

          if (keranjang.kosong) {
            return const Center(child: Text('Keranjang masih kosong'));
          }

          return Column(
            children: [
              Expanded(
                child: ListView.separated(
                  padding: const EdgeInsets.all(16),
                  itemCount: keranjang.items.length,
                  separatorBuilder: (context, i) => const SizedBox(height: 12),
                  itemBuilder:
                      (context, i) => _BarisKeranjang(item: keranjang.items[i]),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        children: [
                          const Text('Total'),
                          const Spacer(),
                          Text(
                            formatRupiah(keranjang.total),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: warnaGelap,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (_) => const CheckoutScreen(),
                              ),
                            );
                          },
                          child: const Text('Checkout'),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}

class _BarisKeranjang extends StatelessWidget {
  const _BarisKeranjang({required this.item});

  final KeranjangItem item;

  @override
  Widget build(BuildContext context) {
    final keranjang = context.read<KeranjangProvider>();

    final detail = [
      item.warna,
      if (item.bentuk != null) item.bentuk!,
    ].join(' • ');

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(12),
            child: Container(
              width: 90,
              height: 90,
              color: warnaMint,
              child: GambarProduk(
                sumber: item.produk.gambar,
                lebar: 90,
                tinggi: 90,
                fit: BoxFit.contain,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.produk.nama,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 4),
                Text(detail, style: const TextStyle(fontSize: 12)),
                const SizedBox(height: 5),
                Text(
                  formatRupiah(item.subtotal),
                  style: const TextStyle(
                    color: warnaUtama,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 4),
          Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 36,
                    ),
                    padding: EdgeInsets.zero,
                    onPressed:
                        () => keranjang.ubahJumlah(item, item.jumlah - 1),
                    icon: const Icon(Icons.remove_circle_outline, size: 21),
                  ),
                  Text('${item.jumlah}'),
                  IconButton(
                    visualDensity: VisualDensity.compact,
                    constraints: const BoxConstraints(
                      minWidth: 32,
                      minHeight: 36,
                    ),
                    padding: EdgeInsets.zero,
                    onPressed:
                        () => keranjang.ubahJumlah(item, item.jumlah + 1),
                    icon: const Icon(Icons.add_circle_outline, size: 21),
                  ),
                ],
              ),
              TextButton(
                onPressed: () => keranjang.hapus(item),
                child: const Text('Hapus'),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
