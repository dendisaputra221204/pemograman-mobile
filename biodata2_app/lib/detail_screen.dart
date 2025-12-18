// lib/detail_screen.dart

import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  // Ini adalah widget halaman kedua Anda
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold adalah kerangka dasar untuk sebuah halaman (memiliki AppBar dan Body)
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Profil'),
        // Anda tidak perlu tombol kembali di sini, karena Scaffold otomatis menambahkannya
        // ketika Anda menggunakan Navigator.push
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Ini adalah Halaman Detail!',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),

            // Tambahkan tombol untuk kembali secara manual (jika diperlukan)
            ElevatedButton(
              onPressed: () {
                // Perintah untuk kembali ke halaman sebelumnya (pop dari stack)
                Navigator.pop(context);
              },
              child: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}
