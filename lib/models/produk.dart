class Produk {
  final String kode;
  final String nama;
  final int harga;

  Produk({
    required this.kode,
    required this.nama,
    required this.harga,
  });

  Produk copyWith({
    String? kode,
    String? nama,
    int? harga,
  }) {
    return Produk(
      kode: kode ?? this.kode,
      nama: nama ?? this.nama,
      harga: harga ?? this.harga,
    );
  }
}
