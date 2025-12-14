import 'package:flutter/material.dart';
import '../models/produk.dart';

class ProdukFormPage extends StatefulWidget {
  final Produk? produk; // null = tambah, ada isi = edit

  const ProdukFormPage({super.key, this.produk});

  @override
  State<ProdukFormPage> createState() => _ProdukFormPageState();
}

class _ProdukFormPageState extends State<ProdukFormPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController kode;
  late TextEditingController nama;
  late TextEditingController harga;

  @override
  void initState() {
    super.initState();
    kode = TextEditingController(text: widget.produk?.kode ?? '');
    nama = TextEditingController(text: widget.produk?.nama ?? '');
    harga =
        TextEditingController(text: widget.produk?.harga.toString() ?? '');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.produk == null
            ? 'Tambah Produk'
            : 'Edit Produk'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: kode,
                decoration:
                    const InputDecoration(labelText: 'Kode Produk'),
                validator: (v) =>
                    v!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: nama,
                decoration:
                    const InputDecoration(labelText: 'Nama Produk'),
                validator: (v) =>
                    v!.isEmpty ? 'Wajib diisi' : null,
              ),
              TextFormField(
                controller: harga,
                decoration:
                    const InputDecoration(labelText: 'Harga'),
                keyboardType: TextInputType.number,
                validator: (v) =>
                    v!.isEmpty ? 'Wajib diisi' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                child: const Text('Simpan'),
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    Navigator.pop(
                      context,
                      Produk(
                        kode: kode.text,
                        nama: nama.text,
                        harga: int.parse(harga.text),
                      ),
                    );
                  }
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
