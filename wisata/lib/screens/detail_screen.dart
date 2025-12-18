import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import '../models/wisata_model.dart';

class DetailScreen extends StatelessWidget {
  final Wisata wisata;

  const DetailScreen({super.key, required this.wisata});

  // FUNGSI INTI: Mengirim pesan ke WhatsApp
  Future<void> _pesanViaWhatsApp(BuildContext context) async {
    // 1. Masukkan nomor WhatsApp admin Anda (awali dengan kode negara, misal 62)
    const String nomorAdmin = "62821810583"; 

    // 2. Susun template pesan otomatis
    String pesan = 
        "Halo Admin, saya ingin memesan tiket wisata:\n\n"
        "*Nama Destinasi:* ${wisata.nama}\n"
        "*Lokasi:* ${wisata.lokasi}\n"
        "*Harga:* Rp ${wisata.harga}\n\n"
        "Mohon informasi langkah selanjutnya. Terima kasih!";

    // 3. Encode pesan agar aman untuk URL
    String url = "https://wa.me/$nomorAdmin?text=${Uri.encodeComponent(pesan)}";
    final Uri uri = Uri.parse(url);

    // 4. Jalankan perintah untuk membuka WhatsApp
    try {
      if (await canLaunchUrl(uri)) {
        await launchUrl(uri, mode: LaunchMode.externalApplication);
      } else {
        throw 'Aplikasi WhatsApp tidak ditemukan atau tidak bisa dibuka';
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e"), backgroundColor: Colors.red),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(wisata.nama), backgroundColor: Colors.blue, foregroundColor: Colors.white),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(wisata.imageUrl, width: double.infinity, height: 300, fit: BoxFit.cover),
            Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(wisata.nama, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(wisata.lokasi, style: const TextStyle(color: Colors.blue, fontSize: 16)),
                  const SizedBox(height: 20),
                  const Text("Tentang Wisata", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 10),
                  Text(wisata.deskripsi, style: const TextStyle(fontSize: 15, height: 1.5, color: Colors.black87)),
                  const SizedBox(height: 40),
                  
                  // TOMBOL PESAN SEKARANG
                  SizedBox(
                    width: double.infinity,
                    height: 55,
                    child: ElevatedButton.icon(
                      onPressed: () => _pesanViaWhatsApp(context),
                      icon: const Icon(Icons.shopping_cart_checkout),
                      label: const Text("Pesan Tiket Sekarang", style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green, // Warna khas WhatsApp
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}