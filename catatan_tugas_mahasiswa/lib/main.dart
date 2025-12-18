import 'package:flutter/material.dart';
import 'services/shared_preferences_service.dart';
import 'views/home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _themeMode = ThemeMode.system;

  @override
  void initState() {
    super.initState();
    _loadTheme();
  }

  // Muat status mode gelap saat aplikasi dimulai
  Future<void> _loadTheme() async {
    final isDark = await SharedPrefService().loadThemeMode();
    setState(() {
      _themeMode = isDark ? ThemeMode.dark : ThemeMode.light;
    });
  }

  // Fungsi yang dipanggil dari HomePage untuk mengubah tema
  void _toggleTheme(bool switchToDark) {
    setState(() {
      _themeMode = switchToDark ? ThemeMode.dark : ThemeMode.light;
    });
    SharedPrefService().saveThemeMode(switchToDark);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Catatan Tugas Mahasiswa',
      theme: ThemeData(
        brightness: Brightness.light,
        primarySwatch: Colors.blue,
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primarySwatch: Colors.blue,
        // Contoh styling dark mode
        scaffoldBackgroundColor: Colors.grey[900],
        cardColor: Colors.grey[850],
      ),
      themeMode: _themeMode, // Mengontrol tema berdasarkan state
      home: HomePage(toggleTheme: _toggleTheme), // Kirim fungsi toggle ke HomePage
    );
  }
}