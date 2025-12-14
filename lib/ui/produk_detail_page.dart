import 'package:flutter/material.dart';
import '../models/produk.dart';

class ProdukDetailPage extends StatelessWidget {
  final Produk produk;

  const ProdukDetailPage({super.key, required this.produk});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Detail Produk')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Kode: ${produk.kode}'),
            Text('Nama: ${produk.nama}'),
            Text('Harga: Rp ${produk.harga}'),
          ],
        ),
      ),
    );
  }
}
