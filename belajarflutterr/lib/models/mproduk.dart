class ProdukModel {
  String? id;
  String? kode;
  String? nama;
  String? harga;
  String? foto;

  ProdukModel({this.id, this.kode, this.nama, this.harga, this.foto});

  factory ProdukModel.fromJson(Map<String, dynamic> json) {
    return ProdukModel(
      // Menggunakan ?.toString() agar jika null tetap null, bukan tulisan "null"
      id: json['id']?.toString(), 
      kode: json['kode']?.toString() ?? '',
      nama: json['nama']?.toString() ?? 'Produk Tanpa Nama',
      harga: json['harga']?.toString() ?? '0',
      foto: json['foto']?.toString() ?? '',
    );
  }
}