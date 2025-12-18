import 'package:flutter/material.dart';
import 'product_model.dart';

class ProductProvider with ChangeNotifier {
  // Dummy Data
  List<Product> _products = [
    Product(id: 'P001', name: 'Kopi Susu', price: 15000, stock: 50),
    Product(id: 'P002', name: 'Roti Bakar', price: 12000, stock: 30),
    Product(id: 'P003', name: 'Air Mineral', price: 5000, stock: 100),
  ];

  List<Product> get products => _products;

  void addProduct(Product product) {
    _products.add(product);
    notifyListeners();
  }

  void updateProduct(Product updatedProduct) {
    final index = _products.indexWhere((p) => p.id == updatedProduct.id);
    if (index != -1) {
      _products[index] = updatedProduct;
      notifyListeners();
    }
  }

  Product? getProductById(String id) {
    return _products.firstWhere((p) => p.id == id);
  }
}