import 'dart:convert';

import 'package:flutter/material.dart';

import '../utils/app_theme.dart';

/// Menampilkan gambar produk dari alamat URL atau data Base64.
class GambarProduk extends StatelessWidget {
  const GambarProduk({
    super.key,
    required this.sumber,
    this.fit = BoxFit.contain,
    this.lebar,
    this.tinggi,
  });

  final String sumber;
  final BoxFit fit;
  final double? lebar;
  final double? tinggi;

  @override
  Widget build(BuildContext context) {
    final kosong = SizedBox(
      width: lebar,
      height: tinggi,
      child: const ColoredBox(
        color: warnaMint,
        child: Icon(Icons.image_not_supported_outlined),
      ),
    );

    if (sumber.isEmpty) return kosong;

    if (sumber.startsWith('data:image')) {
      try {
        final bytes = base64Decode(sumber.substring(sumber.indexOf(',') + 1));

        return Image.memory(
          bytes,
          width: lebar,
          height: tinggi,
          fit: fit,
          gaplessPlayback: true,
          errorBuilder: (context, error, stack) => kosong,
        );
      } catch (_) {
        return kosong;
      }
    }

    return Image.network(
      sumber,
      width: lebar,
      height: tinggi,
      fit: fit,
      errorBuilder: (context, error, stack) {
        final segmen = Uri.tryParse(sumber)?.pathSegments ?? <String>[];
        final berkas = segmen.isEmpty ? '' : segmen.last;

        if (berkas.isEmpty) return kosong;

        return Image.asset(
          'api/images/$berkas',
          width: lebar,
          height: tinggi,
          fit: fit,
          errorBuilder: (context, error, stack) => kosong,
        );
      },
    );
  }
}
