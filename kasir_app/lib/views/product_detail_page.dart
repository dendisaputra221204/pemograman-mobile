import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../data/product_provider.dart';

class ProductDetailPage extends StatelessWidget {
  final String productId;
  const ProductDetailPage({super.key, required this.productId});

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
    final product = context.select(
      (ProductProvider p) => p.getProductById(productId),
    );

    if (product == null) {
      // Tampilkan error jika produk tidak ditemukan (misalnya, jika dihapus)
      return Scaffold(
        appBar: AppBar(title: const Text('Detail Produk')),
        body: const Center(child: Text('Produk tidak ditemukan atau telah dihapus.')),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(product.name),
        actions: [
          IconButton(
            icon: const Icon(Icons.edit),
            onPressed: () {
              // Navigasi ke Halaman Form Edit
              Navigator.pushNamed(context, '/product-form', arguments: product);
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Text('Kode Produk: ${product.id}', style: const TextStyle(fontSize: 16, color: Colors.grey)),
            const SizedBox(height: 16),
            Text(
              formatRupiah(product.price),
              style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Theme.of(context).primaryColor),
            ),
            const Divider(height: 30),
            _buildInfoRow('Stok Saat Ini', product.stock.toString()),
            _buildInfoRow('Kategori', 'Minuman Dingin'), 
            _buildInfoRow('Status', product.stock > 0 ? 'Tersedia' : 'Habis', 
                valueColor: product.stock > 0 ? Colors.green : Colors.red),
            const Spacer(),
            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  // Logika Hapus Produk (Saat ini hanya dummy)
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('${product.name} dihapus (Logic only)')),
                  );
                  Navigator.pop(context); // Kembali ke list
                },
                icon: const Icon(Icons.delete),
                label: const Text('Hapus Produk'),
                style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {Color valueColor = Colors.black}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 16)),
          Text(value, style: TextStyle(color: valueColor, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}