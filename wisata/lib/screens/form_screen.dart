import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/wisata_model.dart';
import '../providers/wisata_provider.dart';

class FormScreen extends StatefulWidget {
  final bool isEdit;
  final Wisata? wisata;
  const FormScreen({Key? key, required this.isEdit, this.wisata}) : super(key: key);

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final _formKey = GlobalKey<FormState>();
  final _namaCtrl = TextEditingController();
  final _lokasiCtrl = TextEditingController();
  final _deskripsiCtrl = TextEditingController();
  final _ratingCtrl = TextEditingController();
  final _hargaCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.isEdit && widget.wisata != null) {
      final w = widget.wisata!;
      _namaCtrl.text = w.nama;
      _lokasiCtrl.text = w.lokasi;
      _deskripsiCtrl.text = w.deskripsi;
      _ratingCtrl.text = w.rating.toString();
      _hargaCtrl.text = w.harga.toString();
    }
  }

  @override
  void dispose() {
    _namaCtrl.dispose();
    _lokasiCtrl.dispose();
    _deskripsiCtrl.dispose();
    _ratingCtrl.dispose();
    _hargaCtrl.dispose();
    super.dispose();
  }

  void _save() {
    if (!_formKey.currentState!.validate()) return;
    final prov = Provider.of<WisataProvider>(context, listen: false);
    
    final id = widget.isEdit && widget.wisata != null
        ? widget.wisata!.id
        : DateTime.now().millisecondsSinceEpoch.toString();

    final wisata = Wisata(
      id: id,
      nama: _namaCtrl.text.trim(),
      lokasi: _lokasiCtrl.text.trim(),
      deskripsi: _deskripsiCtrl.text.trim(),
      // Menggunakan gambar lama jika edit, atau gambar default jika baru
      imageUrl: widget.isEdit ? widget.wisata!.imageUrl : 'https://picsum.photos/400/300',
      rating: double.tryParse(_ratingCtrl.text) ?? 0.0,
      harga: int.tryParse(_hargaCtrl.text) ?? 0,
    );

    if (widget.isEdit && widget.wisata != null) {
      prov.editWisata(id, wisata);
    } else {
      prov.tambahWisata(wisata);
    }

    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.isEdit ? 'Edit Destinasi' : 'Tambah Destinasi'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _namaCtrl,
                decoration: const InputDecoration(labelText: 'Nama Destinasi'),
                validator: (v) => v == null || v.trim().isEmpty ? 'Nama wajib diisi' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _lokasiCtrl,
                decoration: const InputDecoration(labelText: 'Lokasi'),
                validator: (v) => v == null || v.trim().isEmpty ? 'Lokasi wajib diisi' : null,
              ),
              const SizedBox(height: 10),
              TextFormField(
                controller: _deskripsiCtrl,
                decoration: const InputDecoration(labelText: 'Deskripsi'),
                maxLines: 3,
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  Expanded(
                    child: TextFormField(
                      controller: _ratingCtrl,
                      decoration: const InputDecoration(labelText: 'Rating (0-5)'),
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      validator: (v) {
                        if (v == null || v.trim().isEmpty) return null;
                        final val = double.tryParse(v);
                        if (val == null || val < 0 || val > 5) return 'Masukkan 0-5';
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: TextFormField(
                      controller: _hargaCtrl,
                      decoration: const InputDecoration(labelText: 'Harga Tiket'),
                      keyboardType: TextInputType.number,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 30),
              SizedBox(
                height: 50,
                child: ElevatedButton(
                  onPressed: _save,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue,
                    foregroundColor: Colors.white,
                  ),
                  child: Text(
                    widget.isEdit ? 'Simpan Perubahan' : 'Tambah Destinasi',
                    style: const TextStyle(fontWeight: FontWeight.bold),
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