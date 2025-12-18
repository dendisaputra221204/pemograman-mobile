import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../data/product_provider.dart';
import 'package:intl/intl.dart'; // Digunakan untuk format mata uang

class ProductListPage extends StatelessWidget {
  const ProductListPage({super.key});

  // Helper untuk format Rupiah
  String formatRupiah(double amount) {
    final formatCurrency = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );
    return formatCurrency.format(amount);
  }

  @override
  Widget build(BuildContext context) {
    // Watch provider agar UI merespons perubahan data
    final productProvider = context.watch<ProductProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Produk'),
      ),
      body: ListView.builder(
        itemCount: productProvider.products.length,
        itemBuilder: (context, index) {
          final product = productProvider.products[index];
          
          // Tentukan warna stok
          Color stockColor = product.stock < 10 ? Colors.red : Colors.green;

          return ListTile(
            leading: CircleAvatar(
              backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
              child: Text(product.name[0], style: TextStyle(color: Theme.of(context).primaryColor)),
            ),
            title: Text(product.name),
            subtitle: Text(
              'Stok: ${product.stock} | Harga: ${formatRupiah(product.price)}',
              style: TextStyle(color: stockColor),
            ),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {
              // Navigasi ke Halaman Detail
              Navigator.pushNamed(context, '/product-detail', arguments: product.id);
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          // Navigasi ke Halaman Form Tambah
          Navigator.pushNamed(context, '/product-form');
        },
        icon: const Icon(Icons.add),
        label: const Text('Tambah Produk'),
      ),
    );
  }
}