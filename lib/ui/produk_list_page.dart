import 'package:flutter/material.dart';
import '../models/produk.dart';
import 'produk_form_page.dart';
import 'produk_detail_page.dart';

class ProdukListPage extends StatefulWidget {
  const ProdukListPage({super.key});

  @override
  State<ProdukListPage> createState() => _ProdukListPageState();
}

class _ProdukListPageState extends State<ProdukListPage> {
  final List<Produk> produkList = [];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Daftar Produk')),
      body: produkList.isEmpty
          ? const Center(child: Text('Belum ada produk'))
          : ListView.builder(
              itemCount: produkList.length,
              itemBuilder: (context, index) {
                final p = produkList[index];
                return Card(
                  child: ListTile(
                    title: Text(p.nama),
                    subtitle: Text('Rp ${p.harga}'),
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              ProdukDetailPage(produk: p),
                        ),
                      );
                    },
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        // EDIT
                        IconButton(
                          icon: const Icon(Icons.edit),
                          onPressed: () async {
                            final result = await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) =>
                                    ProdukFormPage(produk: p),
                              ),
                            );

                            if (result != null) {
                              setState(() {
                                produkList[index] = result;
                              });
                            }
                          },
                        ),
                        // DELETE
                        IconButton(
                          icon: const Icon(Icons.delete,
                              color: Colors.red),
                          onPressed: () {
                            setState(() {
                              produkList.removeAt(index);
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => const ProdukFormPage(),
            ),
          );

          if (result != null) {
            setState(() {
              produkList.add(result);
            });
          }
        },
      ),
    );
  }
}
