import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

import '../models/api.dart';
import '../models/mproduk.dart';
import 'produk_edit.dart';
import 'produk_add.dart'; // Import halaman tambah
import 'produk_detail.dart'; // Import halaman detail

class ProdukPage extends StatefulWidget {
  const ProdukPage({super.key});

  @override
  State<ProdukPage> createState() => _ProdukPageState();
}

class _ProdukPageState extends State<ProdukPage> {
  // Fungsi fetch data dipisah agar mudah dipanggil ulang (refresh)
  Future<List<ProdukModel>> getProdukList() async {
    try {
      final res = await http.get(Uri.parse(BaseUrl.tampil));
      
      if (res.statusCode == 200) {
        List data = json.decode(res.body);
        return data.map((e) => ProdukModel.fromJson(e)).toList();
      } else {
        throw Exception('Gagal menyambung ke server');
      }
    } catch (e) {
      throw Exception('Masalah koneksi: $e');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Katalog Produk"),
        centerTitle: true,
        elevation: 2,
        actions: [
          // Tombol Tambah Produk
          IconButton(
            onPressed: () {
              Navigator.push(
                context, 
                MaterialPageRoute(builder: (context) => const ProdukAdd())
              ).then((_) => setState(() {}));
            }, 
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async => setState(() {}), // Geser bawah untuk refresh
        child: FutureBuilder<List<ProdukModel>>(
          future: getProdukList(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            }
            
            if (snapshot.hasError) {
              return Center(child: Text("Waduh, ada error: ${snapshot.error}"));
            }

            if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return const Center(child: Text("Belum ada produk nih."));
            }

            return ListView.separated(
              padding: const EdgeInsets.all(12),
              itemCount: snapshot.data!.length,
              separatorBuilder: (context, index) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final produk = snapshot.data![index];
                
                return Card(
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    side: BorderSide(color: Colors.grey.shade300),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(8),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: Image.network(
                        produk.foto ?? "",
                        width: 60,
                        height: 60,
                        fit: BoxFit.cover,
                        errorBuilder: (c, e, s) => Container(
                          color: Colors.grey.shade200,
                          width: 60,
                          child: const Icon(Icons.image_not_supported),
                        ),
                      ),
                    ),
                    title: Text(
                      produk.nama ?? "-",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    subtitle: Text(
                      "Rp ${produk.harga}",
                      style: const TextStyle(color: Colors.teal, fontWeight: FontWeight.w600),
                    ),
                    onTap: () {
                      // Klik area ListTile untuk lihat Detail
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProdukDetail(id: int.parse(produk.id!))
                        ),
                      ).then((_) => setState(() {}));
                    },
                    trailing: IconButton(
                      icon: const Icon(Icons.edit_note, color: Colors.orange),
                      onPressed: () {
                        // Tombol khusus Edit
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => ProdukEdit(produk: produk))
                        ).then((_) => setState(() {}));
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }
}