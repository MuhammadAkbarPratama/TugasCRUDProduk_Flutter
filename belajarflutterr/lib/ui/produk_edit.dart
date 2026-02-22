import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/api.dart';
import '../models/mproduk.dart';

class ProdukEdit extends StatefulWidget {
  final ProdukModel produk;

  const ProdukEdit({Key? key, required this.produk}) : super(key: key);

  @override
  _ProdukEditState createState() => _ProdukEditState();
}

class _ProdukEditState extends State<ProdukEdit> {
  final _formKey = GlobalKey<FormState>();
  bool _isLoading = false; // Celah: Menghindari double-submit
  
  late TextEditingController _kodeController;
  late TextEditingController _namaController;
  late TextEditingController _hargaController;
  late TextEditingController _fotoController;

  @override
  void initState() {
    super.initState();
    // Celah Fix: Gunakan ?? '' agar tidak error jika data null
    _kodeController = TextEditingController(text: widget.produk.kode ?? '');
    _namaController = TextEditingController(text: widget.produk.nama ?? '');
    _hargaController = TextEditingController(text: widget.produk.harga?.toString() ?? '');
    _fotoController = TextEditingController(text: widget.produk.foto ?? '');
  }

  @override
  void dispose() {
    // Celah Fix: Selalu dispose controller untuk menghemat memori
    _kodeController.dispose();
    _namaController.dispose();
    _hargaController.dispose();
    _fotoController.dispose();
    super.dispose();
  }

  Future<void> updateProduk() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isLoading = true);

    try {
      final response = await http.post(
        Uri.parse(BaseUrl.ubah), 
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": widget.produk.id,
          "kode": _kodeController.text.trim(),
          "nama": _namaController.text.trim(),
          "harga": _hargaController.text.trim(),
          "foto": _fotoController.text.trim(),
        }),
      ).timeout(const Duration(seconds: 10)); // Celah: Antisipasi koneksi lemot

      // Debugging: Muncul di console jika ada masalah di server
      print("Respon Server: ${response.body}");

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        if (data['success'] == true || data['status'] == 'success') {
          if (mounted) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Berhasil diupdate!"), backgroundColor: Colors.green),
            );
            Navigator.pop(context, true); 
          }
        } else {
          throw data['message'] ?? "Gagal memperbarui data";
        }
      } else {
        throw "Server Error: ${response.statusCode}";
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Kesalahan: $e"), backgroundColor: Colors.red),
        );
      }
    } finally {
      if (mounted) setState(() => _isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Produk")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              _buildField(_kodeController, "Kode Produk", Icons.qr_code),
              _buildField(_namaController, "Nama Produk", Icons.shopping_cart),
              _buildField(_hargaController, "Harga", Icons.money, isNumber: true),
              _buildField(_fotoController, "Link Foto (URL)", Icons.image),
              const SizedBox(height: 30),
              
              SizedBox(
                width: double.infinity,
                height: 50,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal,
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10))
                  ),
                  onPressed: _isLoading ? null : updateProduk,
                  child: _isLoading 
                    ? const CircularProgressIndicator(color: Colors.white)
                    : const Text("Simpan Perubahan", style: TextStyle(color: Colors.white, fontSize: 16)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildField(TextEditingController controller, String label, IconData icon, {bool isNumber = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        controller: controller,
        keyboardType: isNumber ? TextInputType.number : TextInputType.text,
        decoration: InputDecoration(
          labelText: label,
          prefixIcon: Icon(icon),
          border: const OutlineInputBorder(),
          filled: true,
          fillColor: Colors.grey[50],
        ),
        validator: (v) => (v == null || v.isEmpty) ? "$label tidak boleh kosong" : null,
      ),
    );
  }
}