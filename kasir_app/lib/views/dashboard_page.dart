import 'package:flutter/material.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard Kasir 💰'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // Card Ringkasan Penjualan Hari Ini
            Card(
              child: ListTile(
                leading: const Icon(Icons.receipt, color: Colors.green),
                title: const Text('Penjualan Hari Ini'),
                subtitle: const Text('Rp 5.250.000'),
                trailing: const Icon(Icons.arrow_forward_ios),
                onTap: () {
                  // Navigasi ke Laporan
                },
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              'Aksi Cepat',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            // Tombol Aksi Cepat
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: <Widget>[
                _buildQuickActionButton(
                  context,
                  icon: Icons.point_of_sale,
                  label: 'Mulai Transaksi',
                  onTap: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Layar Transaksi (Belum Dibuat)')),
                    );
                  },
                ),
                _buildQuickActionButton(
                  context,
                  icon: Icons.inventory,
                  label: 'Kelola Produk',
                  onTap: () {
                    Navigator.pushNamed(context, '/products');
                  },
                ),
                _buildQuickActionButton(
                  context,
                  icon: Icons.settings,
                  label: 'Pengaturan',
                  onTap: () {
                    Navigator.pushNamed(context, '/settings');
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickActionButton(BuildContext context, {required IconData icon, required String label, required VoidCallback onTap}) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(15),
          child: Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: Theme.of(context).primaryColor.withOpacity(0.8),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Icon(icon, color: Colors.white, size: 40),
          ),
        ),
        const SizedBox(height: 8),
        Text(label, textAlign: TextAlign.center, style: const TextStyle(fontSize: 12)),
      ],
    );
  }
}