import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/auth_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  // Fungsi Helper untuk Navigasi agar kode lebih rapi
  void _goToPage(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Membuka halaman $title...'),
        duration: const Duration(seconds: 1),
        behavior: SnackBarBehavior.floating,
      ),
    );
    // Di sini nanti Anda bisa menggantinya dengan Navigator.push
  }

  void _confirmLogout(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text('Keluar Aplikasi'),
        content: const Text('Apakah Anda yakin ingin keluar dari akun ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Batal', style: TextStyle(color: Colors.grey)),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(ctx);
              context.read<AuthProvider>().logout();
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
            ),
            child: const Text('Keluar', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final auth = Provider.of<AuthProvider>(context);

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Abu-abu lebih soft
      appBar: AppBar(
        title: const Text('Profil Saya', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.edit_note),
            onPressed: () => _goToPage(context, 'Edit Profil'),
          )
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Column(
          children: [
            // --- HEADER SECTION ---
            Stack(
              children: [
                Container(
                  height: 100,
                  decoration: const BoxDecoration(
                    color: Colors.blue,
                    borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(30),
                      bottomRight: Radius.circular(30),
                    ),
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 20, left: 20, right: 20),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      const CircleAvatar(
                        radius: 35,
                        backgroundColor: Color(0xFFE1D5FF),
                        child: Icon(Icons.person, size: 40, color: Colors.blue),
                      ),
                      const SizedBox(width: 20),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              auth.userName.isNotEmpty ? auth.userName : 'Pengguna',
                              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              auth.userEmail.isNotEmpty ? auth.userEmail : 'Email belum diatur',
                              style: TextStyle(color: Colors.grey[600], fontSize: 14),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),

            const SizedBox(height: 10),

            // --- AKUN SAYA SECTION ---
            _buildSectionTitle('Akun Saya'),
            _buildMenuGroup([
              _buildMenuItem(context, Icons.person_outline, 'Edit Profil', 'Ubah nama dan data pribadi', () => _goToPage(context, 'Edit Profil')),
              _buildMenuItem(context, Icons.history, 'Riwayat Pesanan', 'Lihat tiket & transaksi Anda', () => _goToPage(context, 'Riwayat Pesanan')),
              _buildMenuItem(context, Icons.favorite_border, 'Favorit', 'Destinasi yang Anda sukai', () => _goToPage(context, 'Favorit')),
            ]),

            // --- APLIKASI SECTION ---
            _buildSectionTitle('Layanan Aplikasi'),
            _buildMenuGroup([
              _buildMenuItem(context, Icons.settings_outlined, 'Pengaturan', 'Privasi dan notifikasi', () => _goToPage(context, 'Pengaturan')),
              _buildMenuItem(context, Icons.help_outline, 'Pusat Bantuan', 'Hubungi kami & FAQ', () => _goToPage(context, 'Pusat Bantuan')),
              _buildMenuItem(context, Icons.info_outline, 'Tentang Kami', 'Informasi versi aplikasi', () => _goToPage(context, 'Tentang Kami')),
              _buildMenuItem(context, Icons.logout, 'Keluar', 'Keluar dari sesi akun ini', () => _confirmLogout(context), isLogout: true),
            ]),

            const SizedBox(height: 40),
            Text(
              'Versi 1.0.0 (Stable)',
              style: TextStyle(color: Colors.grey[400], fontSize: 12, letterSpacing: 1.2),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  // Widget untuk Title Section
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 25, vertical: 15),
      child: Align(
        alignment: Alignment.centerLeft,
        child: Text(
          title.toUpperCase(),
          style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Colors.blueGrey, letterSpacing: 1.1),
        ),
      ),
    );
  }

  // Widget untuk mengelompokkan menu di dalam Card agar rapi
  Widget _buildMenuGroup(List<Widget> items) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.03),
            blurRadius: 10,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(children: items),
    );
  }

  // Widget untuk Item Menu dengan Feedback Visual (InkWell)
  Widget _buildMenuItem(BuildContext context, IconData icon, String title, String subtitle, VoidCallback onTap, {bool isLogout = false}) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
          child: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  color: isLogout ? Colors.red[50] : Colors.blue[50],
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 22, color: isLogout ? Colors.red : Colors.blue),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w600,
                        color: isLogout ? Colors.red : Colors.black87,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: TextStyle(fontSize: 12, color: Colors.grey[500]),
                    ),
                  ],
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: 14, color: Colors.grey[300]),
            ],
          ),
        ),
      ),
    );
  }
}