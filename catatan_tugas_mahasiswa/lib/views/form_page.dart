import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';
import '../models/catatan.dart';

class FormPage extends StatefulWidget {
  final Catatan? note; // Null jika Tambah Baru (Create)

  const FormPage({super.key, this.note});

  @override
  State<FormPage> createState() => _FormPageState();
}

class _FormPageState extends State<FormPage> {
  final _formKey = GlobalKey<FormState>();
  final _judulController = TextEditingController();
  final _kontenController = TextEditingController();
  String? _selectedCategory;

  @override
  void initState() {
    super.initState();
    if (widget.note != null) {
      // Mode Edit/Update
      _judulController.text = widget.note!.judul;
      _kontenController.text = widget.note!.konten;
      _selectedCategory = widget.note!.kategori;
    } else {
      // Mode Create
      _selectedCategory = Catatan.categories.first;
    }
  }

  @override
  void dispose() {
    _judulController.dispose();
    _kontenController.dispose();
    super.dispose();
  }

  void _saveCatatan() {
    if (_formKey.currentState!.validate()) {
      final newNote = Catatan(
        // Gunakan ID yang sudah ada jika edit, atau buat baru jika create
        id: widget.note?.id ?? const Uuid().v4(), 
        judul: _judulController.text,
        konten: _kontenController.text,
        tanggalDibuat: widget.note?.tanggalDibuat ?? DateTime.now(), // Pertahankan tanggal lama saat edit
        kategori: _selectedCategory!,
      );
      // Kembali ke HomePage, mengirimkan objek Catatan yang baru/diperbarui
      Navigator.pop(context, newNote);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.note == null ? 'Tambah Catatan Baru' : 'Edit Catatan'),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16.0),
          children: <Widget>[
            // TextFormField Judul
            TextFormField(
              controller: _judulController,
              decoration: const InputDecoration(labelText: 'Judul Tugas'),
              validator: (value) => value == null || value.isEmpty ? 'Judul wajib diisi' : null,
            ),
            const SizedBox(height: 16),

            // TextFormField Konten
            TextFormField(
              controller: _kontenController,
              decoration: const InputDecoration(labelText: 'Detail Tugas/Deskripsi'),
              maxLines: 5,
              validator: (value) => value == null || value.isEmpty ? 'Konten wajib diisi' : null,
            ),
            const SizedBox(height: 16),

            // DropdownButtonFormField Kategori
            DropdownButtonFormField<String>(
              value: _selectedCategory,
              decoration: const InputDecoration(labelText: 'Kategori'),
              items: Catatan.categories.map((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  _selectedCategory = newValue;
                });
              },
              validator: (value) => value == null ? 'Pilih kategori' : null,
            ),
            const SizedBox(height: 30),

            // Tombol Simpan
            ElevatedButton(
              onPressed: _saveCatatan,
              child: const Text('Simpan Catatan'),
            ),

            // Opsi Delete hanya untuk mode Edit
            if (widget.note != null)
              Padding(
                padding: const EdgeInsets.only(top: 10),
                child: ElevatedButton(
                  onPressed: () {
                    // Signal ke HomePage untuk menghapus (mengirim true)
                    Navigator.pop(context, true); 
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.red,
                  ),
                  child: const Text('Hapus Catatan', style: TextStyle(color: Colors.white)),
                ),
              ),
          ],
        ),
      ),
    );
  }
}