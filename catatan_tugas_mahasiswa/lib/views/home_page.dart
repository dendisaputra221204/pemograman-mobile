import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:uuid/uuid.dart'; // Package UUID untuk ID unik
import '../models/catatan.dart';
import '../services/shared_preferences_service.dart';
import '../utils/icon_mapper.dart';
import 'form_page.dart';

class HomePage extends StatefulWidget {
  final Function(bool) toggleTheme;
  const HomePage({super.key, required this.toggleTheme});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  List<Catatan> _notes = [];
  String? _selectedFilterCategory; // Filter: null = Semua

  @override
  void initState() {
    super.initState();
    _loadNotes();
  }

  Future<void> _loadNotes() async {
    final notes = await SharedPrefService().loadNotes();
    setState(() {
      _notes = notes;
    });
  }

  Future<void> _handleSave(Catatan newNote) async {
    // Logika ini akan dipanggil dari FormPage setelah pop
    var existingIndex = _notes.indexWhere((n) => n.id == newNote.id);

    if (existingIndex != -1) {
      // Update
      _notes[existingIndex] = newNote;
    } else {
      // Add
      _notes.insert(0, newNote); // Tambahkan di awal
    }
    await SharedPrefService().saveNotes(_notes);
    setState(() {}); // Refresh UI
  }

  Future<void> _deleteNote(String id) async {
    setState(() {
      _notes.removeWhere((n) => n.id == id);
    });
    await SharedPrefService().saveNotes(_notes);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Catatan dihapus!')),
    );
  }

  List<Catatan> get _filteredNotes {
    if (_selectedFilterCategory == null) {
      return _notes;
    }
    return _notes.where((note) => note.kategori == _selectedFilterCategory).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Catatan Tugas Mahasiswa'),
        actions: <Widget>[
          // --- Filter Dropdown ---
          DropdownButton<String>(
            value: _selectedFilterCategory,
            hint: const Text('Filter Kategori'),
            underline: Container(), // Hapus garis bawah
            items: <DropdownMenuItem<String>>[
              const DropdownMenuItem(value: null, child: Text('Semua')),
              ...Catatan.categories.map((String category) {
                return DropdownMenuItem<String>(
                  value: category,
                  child: Text(category),
                );
              }),
            ],
            onChanged: (String? newValue) {
              setState(() {
                _selectedFilterCategory = newValue;
              });
            },
          ),
          // --- Dark Mode Toggle ---
          IconButton(
            icon: Icon(Theme.of(context).brightness == Brightness.dark
                ? Icons.light_mode
                : Icons.dark_mode),
            onPressed: () {
              // Panggil fungsi toggleTheme dari MyApp
              widget.toggleTheme(Theme.of(context).brightness == Brightness.light);
            },
          ),
        ],
      ),
      body: _filteredNotes.isEmpty
          ? Center(child: Text(_selectedFilterCategory == null ? 'Tidak ada catatan.' : 'Tidak ada catatan di kategori ini.'))
          : ListView.builder(
              itemCount: _filteredNotes.length,
              itemBuilder: (context, index) {
                final note = _filteredNotes[index];
                return ListTile(
                  leading: Icon(getCategoryIcon(note.kategori)), // <-- Ikon Kategori
                  title: Text(note.judul),
                  subtitle: Text(
                      '${note.kategori} - Dibuat: ${DateFormat('dd MMM yyyy').format(note.tanggalDibuat)}'), // <-- Tanggal Dibuat
                  onTap: () async {
                    // Navigasi ke Edit/Update
                    final result = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => FormPage(note: note),
                      ),
                    );
                    if (result != null && result is Catatan) {
                      await _handleSave(result);
                    } else if (result == true) {
                      // Jika true dikirim, berarti delete
                      await _loadNotes(); 
                    }
                  },
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.red),
                    onPressed: () => _deleteNote(note.id),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          // Navigasi ke Tambah/Create
          final result = await Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => FormPage(),
            ),
          );
          if (result != null && result is Catatan) {
            await _handleSave(result);
          }
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}