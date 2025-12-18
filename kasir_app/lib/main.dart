// lib/main.dart (KODE INTEGRASI APLIKASI KASIR)

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// Import data
import 'data/product_provider.dart';
import 'data/product_model.dart';

// Import views
import 'views/dashboard_page.dart';
import 'views/product_list_page.dart';
import 'views/product_detail_page.dart';
import 'views/product_form_page.dart';
import 'views/settings_page.dart';

void main() {
  runApp(const MyApp()); 
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
      ],
      child: MaterialApp(
        title: 'POS Flutter App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          useMaterial3: true,
        ),
        initialRoute: '/', // Penting: Mulai dari DashboardPage
        routes: {
          '/': (context) => const DashboardPage(), // Ini adalah halaman yang Anda cari!
          '/products': (context) => const ProductListPage(),
          '/settings': (context) => const SettingsPage(),
        },
        
        onGenerateRoute: (settings) {
          if (settings.name == '/product-form') {
            final product = settings.arguments as Product?;
            return MaterialPageRoute(
              builder: (context) => ProductFormPage(productToEdit: product),
            );
          }
          
          if (settings.name == '/product-detail') {
            final productId = settings.arguments as String?;
            if (productId == null) {
              return MaterialPageRoute(builder: (context) => const ProductListPage());
            }
            return MaterialPageRoute(
              builder: (context) => ProductDetailPage(productId: productId),
            );
          }
          
          return null;
        },
      ),
    );
  }
}