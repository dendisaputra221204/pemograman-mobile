// lib/views/product_form_page.dart

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:currency_text_input_formatter/currency_text_input_formatter.dart';
// >>>>>> TAMBAHKAN BARIS INI: <<<<<<
import 'package:intl/intl.dart'; 
// >>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
import '../data/product_model.dart';
import '../data/product_provider.dart';

// ... (lanjutkan kode)

class ProductFormPage extends StatefulWidget {
  final Product? productToEdit;
  const ProductFormPage({super.key, this.productToEdit});

  @override
  State<ProductFormPage> createState() => _ProductFormPageState();
}

class _ProductFormPageState extends State<ProductFormPage> {
  final _formKey = GlobalKey<FormState>();
  late String _name;
  late double _price;
  late int _stock;
  late String _id;
  
  // Controller untuk harga agar format Rupiah bekerja
  late TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    final product = widget.productToEdit;
    
    // Inisialisasi data
    _name = product?.name ?? '';
    _price = product?.price ?? 0.0;
    _stock = product?.stock ?? 0;
    // ID baru jika tambah
    _id = product?.id ?? 'P-${DateTime.now().millisecondsSinceEpoch}'; 
    
    // Inisialisasi controller dengan nilai awal harga (tanpa simbol Rp)
    _priceController = TextEditingController(
      text: _price == 0.0 ? '' : _price.toStringAsFixed(0),
    );
  }

  @override
  void dispose() {
    _priceController.dispose();
    super.dispose();
  }

  void _saveForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      // Mengambil nilai double dari controller yang sudah diformat
      // Remove all non-digit characters except for a dot (if decimal is needed)
      final rawPriceString = _priceController.text.replaceAll(RegExp(r'[^\d]'), '');
      _price = double.tryParse(rawPriceString) ?? 0.0;
      
      if (_price <= 0) {
        // Handle case where price formatting failed or is zero
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Harga jual tidak boleh nol.')),
        );
        return;
      }

      final newProduct = Product(
        id: _id,
        name: _name,
        price: _price,
        stock: _stock,
      );

      final productProvider = Provider.of<ProductProvider>(context, listen: false);

      if (widget.productToEdit == null) {
        productProvider.addProduct(newProduct);
      } else {
        productProvider.updateProduct(newProduct);
      }
      
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('${newProduct.name} berhasil disimpan!')),
      );
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    final isEditing = widget.productToEdit != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(isEditing ? 'Edit Produk' : 'Tambah Produk Baru'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: <Widget>[
            TextFormField(
              initialValue: _name,
              decoration: const InputDecoration(labelText: 'Nama Produk'),
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Mohon masukkan nama produk.';
                }
                return null;
              },
              onSaved: (value) => _name = value!,
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _priceController,
              decoration: const InputDecoration(labelText: 'Harga Jual (Rp)'),
              keyboardType: TextInputType.number,
              // Menggunakan CurrencyTextInputFormatter
              // Kode Perbaikan (Menggunakan Argumen Positional sesuai Versi Terbaru)
           // Kode Perbaikan (Hanya menggunakan CurrencyTextInputFormatter tanpa argumen)
// Kode Perbaikan Akhir:
// Kode Perbaikan Akhir:
inputFormatters: [
  FilteringTextInputFormatter.digitsOnly,
  // --- Buat objek NumberFormat dan berikan sebagai argumen posisional ---
  CurrencyTextInputFormatter(
    NumberFormat.currency(
      locale: 'id',
      symbol: 'Rp ', // Tampilkan simbol Rupiah
      decimalDigits: 0, // Tanpa angka di belakang koma (Rp 15.000, bukan Rp 15.000,00)
    ),
  ),
  // ---------------------------------------------------------------------
],
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return 'Masukkan harga jual.';
                }
                return null;
              },
              // OnSaved tidak digunakan karena nilai diambil dari controller
              // onSaved: (value) => _price dihitung di _saveForm
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: _stock == 0 ? '' : _stock.toString(),
              decoration: const InputDecoration(labelText: 'Stok Awal/Saat Ini'),
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              validator: (value) {
                if (value == null || int.tryParse(value) == null || int.parse(value) < 0) {
                  return 'Masukkan jumlah stok yang valid.';
                }
                return null;
              },
              onSaved: (value) => _stock = int.parse(value!),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _saveForm,
              style: ElevatedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
              ),
              child: Text(isEditing ? 'Simpan Perubahan' : 'Tambah Produk'),
            ),
          ],
        ),
      ),
    );
  }
}