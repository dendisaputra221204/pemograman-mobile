import 'package:flutter/material.dart';
import 'home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Student Notes App',
      // Menonaktifkan banner debug
      debugShowCheckedModeBanner: false, 
      theme: ThemeData(
        // Menggunakan skema warna biru untuk tema aplikasi
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blue),
        useMaterial3: true,
        // Gaya untuk ListTile yang sedikit lebih menonjol
        listTileTheme: const ListTileThemeData(
          contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 4),
        ),
      ),
      // Halaman awal aplikasi
      home: const HomePage(),
    );
  }
}