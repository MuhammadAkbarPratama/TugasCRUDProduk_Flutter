import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/api.dart';

class ProdukAdd extends StatefulWidget {
  const ProdukAdd({super.key});

  @override
  State<ProdukAdd> createState() => _ProdukAddState();
}

class _ProdukAddState extends State<ProdukAdd> {
  final _formKey = GlobalKey<FormState>();

  // Controller dibersihkan, _stokController dihapus karena tidak ada di DB
  final TextEditingController _kodeController = TextEditingController();
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _hargaController = TextEditingController();
  final TextEditingController _fotoController = TextEditingController();

  bool _isLoading = false;

  Future<void> _simpanProduk() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final response = await http.post(
        Uri.parse(BaseUrl.tambah),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "kode": _kodeController.text,
          "nama": _namaController.text,
          "harga": _hargaController.text,
          "foto": _fotoController.text,
        }),
      );

      print("Respon PHP: ${response.body}");

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        if (data['success'] != null || data['status'] == 'success') {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Produk Berhasil Ditambah!")),
            );
            Navigator.pop(context, true);
          }
        } else {
          print("Gagal: ${data['error'] ?? data['message']}");
        }
      }
    } catch (e) {
      debugPrint("Kesalahan: $e");
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tambah Produk Baru")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildInput(_kodeController, "Kode Produk", Icons.qr_code),
              const SizedBox(height: 15),
              _buildInput(_namaController, "Nama Produk", Icons.shopping_bag),
              const SizedBox(height: 15),
              _buildInput(_hargaController, "Harga", Icons.attach_money, isNumber: true),
              const SizedBox(height: 15),
              // Input stok dihapus dari tampilan UI
              _buildInput(_fotoController, "Link Foto (URL)", Icons.link),
              const SizedBox(height: 30),
              
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  onPressed: _isLoading ? null : _simpanProduk,
                  style: ElevatedButton.styleFrom(backgroundColor: Colors.teal),
                  child: _isLoading 
                    ? const CircularProgressIndicator(color: Colors.white) 
                    : const Text("Simpan Produk", style: TextStyle(color: Colors.white)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildInput(TextEditingController controller, String label, IconData icon, {bool isNumber = false}) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
      ),
      validator: (value) => (value == null || value.isEmpty) ? "Wajib diisi" : null,
    );
  }
}