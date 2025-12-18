import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/todo.dart'; // Pastikan path ini benar

class TodoService {
  static const String _key = "todos"; // Menggunakan _key untuk konstanta privat

  Future<List<Todo>> loadTodos() async {
    final prefs = await SharedPreferences.getInstance();
    final data = prefs.getString(_key);

    if (data == null) return [];

    final List<dynamic> jsonList = jsonDecode(data);
    // Pastikan Todo.fromJson didefinisikan di model/todo.dart
    return jsonList.map((item) => Todo.fromJson(item as Map<String, dynamic>)).toList();
  }

  Future<void> saveTodos(List<Todo> todos) async {
    final prefs = await SharedPreferences.getInstance();
    
    // Pastikan todo.toJson didefinisikan di model/todo.dart
    final String data =
        jsonEncode(todos.map((todo) => todo.toJson()).toList());

    await prefs.setString(_key, data);
  }
}