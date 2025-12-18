import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan Aplikasi'),
      ),
      body: ListView(
        children: <Widget>[
          // Bagian Akun
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Pengaturan Akun', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          ListTile(
            leading: const Icon(Icons.person),
            title: const Text('Edit Profil Pengguna'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.lock),
            title: const Text('Ubah Kata Sandi'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          const Divider(),

          // Bagian Aplikasi Kasir
          const Padding(
            padding: EdgeInsets.all(16.0),
            child: Text('Konfigurasi Kasir', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
          ),
          ListTile(
            leading: const Icon(Icons.print),
            title: const Text('Pengaturan Printer Struk'),
            subtitle: const Text('Status: Terhubung'),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: () {},
          ),
          SwitchListTile(
            title: const Text('Mode Offline'),
            subtitle: const Text('Simpan transaksi lokal saat internet mati'),
            value: true, // Contoh nilai
            onChanged: (bool value) {
              // Logika ganti mode offline
            },
          ),
          const Divider(),

          // Tombol Logout
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton.icon(
              onPressed: () {
                // Logika Logout
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              icon: const Icon(Icons.logout),
              label: const Text('Logout'),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.red,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 12),
              ),
            ),
          ),
        ],
      ),
    );
  }
}