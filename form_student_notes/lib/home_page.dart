import 'package:flutter/material.dart';
import 'note_form_page.dart';
import 'note.dart';

// Halaman utama untuk menampilkan daftar catatan, dan mengelola logika CRUD
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // List in-memory untuk menyimpan semua objek Note (Data Read)
  final List<Note> _notes = [
    // Contoh data awal
    Note(title: "Tugas Struktur Data", content: "Selesaikan implementasi Tree Traversal sebelum deadline hari Jumat. Jangan lupa buat dokumentasinya."),
    Note(title: "Rapat Organisasi", content: "Diskusi acara BEM bulan depan. Siapkan materi proposal dana."),
  ];

  // Fungsi untuk menambah catatan baru (Create)
  Future<void> _addNote() async {
    // Navigasi ke NoteFormPage tanpa existingNote
    final result = await Navigator.push<Note>(
      context,
      MaterialPageRoute(
        builder: (context) => const NoteFormPage(),
      ),
    );

    // Jika hasil (result) tidak kosong, tambahkan ke list
    if (result != null) {
      setState(() {
        _notes.add(result);
      });
      _showSnackbar('Catatan berhasil ditambahkan');
    }
  }

  // Fungsi untuk mengedit catatan (Update)
  Future<void> _editNote(int index) async {
    final current = _notes[index];
    // Navigasi ke NoteFormPage dengan existingNote yang dipilih
    final result = await Navigator.push<Note>(
      context,
      MaterialPageRoute(
        builder: (context) => NoteFormPage(existingNote: current),
      ),
    );

    // Jika hasil (result) tidak kosong, perbarui item pada index yang sama
    if (result != null) {
      setState(() {
        _notes[index] = result;
      });
      _showSnackbar('Catatan berhasil diperbarui');
    }
  }

  // Fungsi untuk menghapus catatan (Delete)
  void _deleteNote(int index) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Konfirmasi Hapus'),
        content: const Text('Yakin ingin menghapus catatan ini secara permanen?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context), // Batal
            child: const Text('Batal'),
          ),
          TextButton(
            onPressed: () {
              setState(() {
                _notes.removeAt(index);
              });
              Navigator.pop(context); // Tutup dialog
              _showSnackbar('Catatan dihapus');
            },
            child: const Text('Hapus', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  // Fungsi utilitas untuk menampilkan Snackbar
  void _showSnackbar(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Student Notes'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: _notes.isEmpty
          ? const Center(
              // Tampilan jika list catatan kosong
              child: Padding(
                padding: EdgeInsets.all(32.0),
                child: Text(
                  'Belum ada catatan.\nTekan tombol "Tambah" di bawah untuk membuat catatan pertama Anda.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16, color: Colors.grey),
                ),
              ),
            )
          // Tampilan jika list tidak kosong (Read)
          : ListView.builder(
              itemCount: _notes.length,
              itemBuilder: (context, index) {
                final note = _notes[index];
                return Card(
                  margin:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  elevation: 2,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: ListTile(
                    // Menampilkan judul catatan
                    title: Text(
                      note.title,
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    // Menampilkan isi singkat catatan
                    subtitle: Text(
                      note.content,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    // Aksi saat ListTile di-tap (Update)
                    onTap: () => _editNote(index),
                    // Tombol Hapus (Delete)
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.redAccent),
                      onPressed: () => _deleteNote(index),
                    ),
                  ),
                );
              },
            ),
      // Tombol Tambah (Create)
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _addNote,
        icon: const Icon(Icons.add),
        label: const Text('Tambah Catatan'),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
    );
  }
}