import 'dart:convert';

class Catatan {
  final String id;
  final String judul;
  final String konten;
  final DateTime tanggalDibuat;
  final String kategori;

  Catatan({
    required this.id,
    required this.judul,
    required this.konten,
    required this.tanggalDibuat,
    required this.kategori,
  });

  static List<String> categories = ['Kuliah', 'Organisasi', 'Pribadi', 'Lain-lain'];

  // Konversi dari objek Catatan ke Map (JSON)
  Map<String, dynamic> toJson() => {
    'id': id,
    'judul': judul,
    'konten': konten,
    'tanggalDibuat': tanggalDibuat.toIso8601String(), // Simpan DateTime sebagai String
    'kategori': kategori,
  };

  // Konversi dari Map (JSON) ke objek Catatan
  factory Catatan.fromJson(Map<String, dynamic> json) {
    return Catatan(
      id: json['id'] as String,
      judul: json['judul'] as String,
      konten: json['konten'] as String,
      tanggalDibuat: DateTime.parse(json['tanggalDibuat'] as String),
      kategori: json['kategori'] as String,
    );
  }

  // Helper untuk mengonversi List<Catatan> ke JSON String yang bisa disimpan
  static String encode(List<Catatan> notes) => json.encode(
        notes.map<Map<String, dynamic>>((note) => note.toJson()).toList(),
      );

  // Helper untuk mengonversi JSON String yang tersimpan ke List<Catatan>
  static List<Catatan> decode(String notesString) {
    if (notesString.isEmpty) return [];
    final decoded = json.decode(notesString) as List<dynamic>;
    return decoded.map<Catatan>((item) => Catatan.fromJson(item as Map<String, dynamic>)).toList();
  }
}