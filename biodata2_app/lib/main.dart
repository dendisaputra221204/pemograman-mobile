import 'package:flutter/material.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'detail_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Profile Card App',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF3F6FA),
      ),
      home: const ProfileDashboard(),
    );
  }
}

class ProfileDashboard extends StatelessWidget {
  const ProfileDashboard({super.key});

  final String nama = "Muhammad Dendi Saputra";
  final String nim = "701230078";
  final String hobi = "Olahraga";
  final List<String> keahlian = const ["Flutter", "Dart", "UI/UX Dasar"];

  // 🔹 Widget Card Info
  Widget _infoCard(IconData icon, String title, String value, Color color) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: const [BoxShadow(blurRadius: 5, color: Colors.black12)],
      ),
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: color.withValues(alpha: 0.2),
            radius: 25,
            child: Icon(icon, color: color, size: 26),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(fontSize: 13, color: Colors.black54),
                ),
                const SizedBox(height: 5),
                Text(
                  value,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 🔹 Widget Chip Keahlian
  Widget _skillChip(String skill) => Chip(
    label: Text(skill, style: const TextStyle(color: Colors.white)),
    backgroundColor: const Color(0xFF4BA3F2),
  );

  // 🔹 Widget Baris Sosial Media
  Widget _socialRow() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: const [
        Icon(Icons.email, color: Colors.blue, size: 28),
        SizedBox(width: 15),
        FaIcon(FontAwesomeIcons.instagram, color: Colors.pink, size: 28),
        SizedBox(width: 15),
        FaIcon(FontAwesomeIcons.whatsapp, color: Colors.green, size: 28),
        SizedBox(width: 15),
        FaIcon(FontAwesomeIcons.github, color: Colors.black, size: 28),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Profil Mahasiswa'),
        backgroundColor: const Color(0xFF3C8CC8),
        foregroundColor: Colors.white,
        centerTitle: true,
        elevation: 2,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔹 Foto & Nama
            Container(
              decoration: BoxDecoration(
                color: const Color(0xFF3C8CC8),
                borderRadius: BorderRadius.circular(20),
              ),
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const CircleAvatar(
                    radius: 55,
                    backgroundImage: AssetImage('assets/dendi.jpg'),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    nama,
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const Text(
                    "Mahasiswa Sistem Informasi",
                    style: TextStyle(color: Colors.white70, fontSize: 15),
                  ),
                  const SizedBox(height: 10),
                  _socialRow(),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 🔹 Grid informasi
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                _infoCard(Icons.badge, "NIM", nim, Colors.orange),
                _infoCard(Icons.favorite, "Hobi", hobi, Colors.redAccent),
              ],
            ),

            const SizedBox(height: 25),

            // 🔹 Keahlian
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "Keahlian",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                  ),
                  const SizedBox(height: 10),
                  Wrap(spacing: 8, children: keahlian.map(_skillChip).toList()),
                ],
              ),
            ),

            const SizedBox(height: 25),

            // 🔹 Biografi
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: const [
                  BoxShadow(blurRadius: 4, color: Colors.black12),
                ],
              ),
              padding: const EdgeInsets.all(16),
              child: const Text(
                "Memilih teknologi adalah langkah cerdas. Ini adalah titik temu di mana logika menjadi fondasi dan kreativitas menjadi moto penggerak. Dengan minat pada pemrograman, saya fokus pada pengembangan aplikasi menggunakan Flutter. Olahraga menjadi penyeimbang untuk menjaga konsentrasi.",
                style: TextStyle(fontSize: 15, height: 1.5),
                textAlign: TextAlign.justify,
              ),
            ),

            const SizedBox(height: 30),

            // 🔹 Tombol ke Detail
            ElevatedButton.icon(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const DetailScreen()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF3C8CC8),
                padding: const EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              icon: const Icon(Icons.arrow_forward, color: Colors.white),
              label: const Text(
                "Lihat Detail Lainnya",
                style: TextStyle(color: Colors.white, fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
