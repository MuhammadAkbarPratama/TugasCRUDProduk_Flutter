import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/api.dart';
import '../models/mproduk.dart';
import 'produk_edit.dart'; // Import halaman edit

class ProdukDetail extends StatefulWidget {
  final int id; 
  const ProdukDetail({super.key, required this.id});

  @override
  State<ProdukDetail> createState() => _ProdukDetailState();
}

class _ProdukDetailState extends State<ProdukDetail> {
  ProdukModel? _produk;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _ambilDetail();
  }

  Future<void> _ambilDetail() async {
    try {
      final res = await http.get(Uri.parse("${BaseUrl.detail}?id=${widget.id}"));
      if (res.statusCode == 200) {
        setState(() {
          _produk = ProdukModel.fromJson(jsonDecode(res.body));
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Gagal muat detail: $e");
    }
  }

  Future<void> _hapusProduk() async {
    try {
      final res = await http.get(Uri.parse("${BaseUrl.hapus}?id=${widget.id}"));
      final data = jsonDecode(res.body);
      
      if (data['status'] == 'success' || data['success'] != null) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Produk berhasil dihapus")),
          );
          Navigator.pop(context, true); 
        }
      }
    } catch (e) {
      debugPrint("Gagal hapus: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text("Detail Produk"),
        actions: [
          // Tambahkan tombol Edit di Pojok Kanan Atas
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () async {
              if (_produk != null) {
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProdukEdit(produk: _produk!),
                  ),
                );
                if (result == true) _ambilDetail(); // Refresh data setelah edit
              }
            },
          )
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(15),
            child: Image.network(
              _produk?.foto ?? "",
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (c, e, s) => Container(
                height: 250,
                color: Colors.grey[200],
                child: const Icon(Icons.broken_image, size: 100),
              ),
            ),
          ),
          const SizedBox(height: 20),
          Text(
            _produk?.nama ?? "-",
            style: const TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 5),
          Text(
            "Kode: ${_produk?.kode}",
            style: const TextStyle(fontSize: 14, color: Colors.grey),
          ),
          const SizedBox(height: 10),
          Text(
            "Rp ${_produk?.harga}",
            style: const TextStyle(fontSize: 22, color: Colors.teal, fontWeight: FontWeight.bold),
          ),
          const Divider(height: 40),
          // Stok dihapus dari sini karena tidak ada di tabel database kamu
          const SizedBox(height: 20),
          
          ElevatedButton.icon(
            onPressed: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: const Text("Hapus Produk?"),
                  content: const Text("Data yang dihapus tidak bisa dikembalikan."),
                  actions: [
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text("Batal")),
                    TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        _hapusProduk();
                      }, 
                      child: const Text("Ya, Hapus", style: TextStyle(color: Colors.red))
                    ),
                  ],
                ),
              );
            },
            icon: const Icon(Icons.delete_forever, color: Colors.white),
            label: const Text("Hapus Produk Ini", style: TextStyle(color: Colors.white)),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              padding: const EdgeInsets.symmetric(vertical: 15),
            ),
          ),
        ],
      ),
    );
  }
}