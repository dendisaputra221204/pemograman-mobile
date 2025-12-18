import 'package:flutter/material.dart';
import 'note.dart';

// Halaman ini digunakan untuk membuat (Create) atau memperbarui (Update) catatan.
class NoteFormPage extends StatefulWidget {
  // Catatan yang sudah ada (hanya ada saat mode Edit)
  final Note? existingNote;

  const NoteFormPage({super.key, this.existingNote});

  @override
  State<NoteFormPage> createState() => _NoteFormPageState();
}

class _NoteFormPageState extends State<NoteFormPage> {
  // GlobalKey untuk validasi formulir
  final _formKey = GlobalKey<FormState>();
  
  // Controller untuk input judul dan konten
  late TextEditingController _titleController;
  late TextEditingController _contentController;

  // Cek apakah halaman ini dalam mode edit (catatan lama ada)
  bool get isEditMode => widget.existingNote != null;

  @override
  void initState() {
    super.initState();
    // Inisialisasi controller dengan data lama jika mode edit, atau string kosong jika mode tambah
    _titleController =
        TextEditingController(text: widget.existingNote?.title ?? '');
    _contentController =
        TextEditingController(text: widget.existingNote?.content ?? '');
  }

  @override
  void dispose() {
    // Membuang controller saat widget dibuang untuk mencegah kebocoran memori
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  // Fungsi untuk menyimpan catatan
  void _saveNote() {
    // Validasi formulir
    if (!_formKey.currentState!.validate()) return;

    // Membuat objek Note baru dari input
    final newNote = Note(
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
    );

    // Mengembalikan objek Note baru ke halaman sebelumnya (HomePage)
    // Ini menyelesaikan operasi 'Create' atau 'Update'
    Navigator.pop(context, newNote);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Judul AppBar disesuaikan dengan mode
        title: Text(isEditMode ? 'Edit Catatan' : 'Catatan Baru'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              // Input Judul
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Judul',
                  border: OutlineInputBorder(),
                  prefixIcon: Icon(Icons.title),
                ),
                // Validator: memastikan judul tidak kosong
                validator: (value) =>
                    value == null || value.trim().isEmpty ? 'Judul wajib diisi' : null,
              ),
              const SizedBox(height: 16),
              // Input Isi Catatan (menggunakan Expanded agar mengisi sisa ruang)
              Expanded(
                child: TextFormField(
                  controller: _contentController,
                  decoration: const InputDecoration(
                    labelText: 'Isi Catatan',
                    border: OutlineInputBorder(),
                    alignLabelWithHint: true,
                    // Mengizinkan multi-baris
                    prefixIcon: Padding(
                      padding: EdgeInsets.only(bottom: 250),
                      child: Icon(Icons.description),
                    ),
                  ),
                  maxLines: null, // Mengaktifkan multi-baris
                  expands: true, // Membuatnya mengisi ruang Expanded
                  textAlignVertical: TextAlignVertical.top,
                  // Validator: memastikan isi catatan tidak kosong
                  validator: (value) => value == null || value.trim().isEmpty
                      ? 'Isi catatan tidak boleh kosong'
                      : null,
                ),
              ),
              const SizedBox(height: 16),
              // Tombol Simpan
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: _saveNote,
                  icon: const Icon(Icons.save),
                  // Teks tombol disesuaikan
                  label: Text(isEditMode ? 'Simpan Perubahan' : 'Simpan'),
                  style: FilledButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}