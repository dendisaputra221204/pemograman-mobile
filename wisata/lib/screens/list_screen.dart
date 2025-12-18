import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/wisata_provider.dart';
import 'form_screen.dart'; 
import 'detail_screen.dart';

class ListScreen extends StatelessWidget {
  const ListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wisataProv = Provider.of<WisataProvider>(context);
    final data = wisataProv.items;

    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA), // Latar belakang abu-abu sangat muda
      appBar: AppBar(
        title: const Text("Kelola Destinasi", style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
        elevation: 0,
        centerTitle: true,
      ),
      body: data.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.map_outlined, size: 80, color: Colors.grey[400]),
                  const SizedBox(height: 10),
                  const Text("Belum ada destinasi yang terdaftar", style: TextStyle(color: Colors.grey)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: data.length,
              itemBuilder: (context, i) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 15),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 10,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    leading: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: data[i].imageUrl.isNotEmpty
                          ? Image.network(
                              data[i].imageUrl,
                              width: 70,
                              height: 70,
                              fit: BoxFit.cover,
                            )
                          : Container(
                              width: 70,
                              height: 70,
                              color: Colors.grey[200],
                              alignment: Alignment.center,
                              child: const Icon(Icons.photo, color: Colors.grey),
                            ),
                    ),
                    title: Text(
                      data[i].nama,
                      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(height: 5),
                        Row(
                          children: [
                            const Icon(Icons.location_on, size: 14, color: Colors.blue),
                            const SizedBox(width: 4),
                            Text(data[i].lokasi, style: const TextStyle(fontSize: 12)),
                          ],
                        ),
                        const SizedBox(height: 5),
                        Text(
                          data[i].harga == 0 ? 'Gratis' : 'Rp ${data[i].harga}',
                          style: const TextStyle(color: Colors.orange, fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    trailing: PopupMenuButton(
                      icon: const Icon(Icons.more_vert),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                      itemBuilder: (context) => [
                        PopupMenuItem(
                          child: const ListTile(
                            leading: Icon(Icons.edit, color: Colors.orange),
                            title: Text("Edit"),
                            contentPadding: EdgeInsets.zero,
                          ),
                          onTap: () {
                            // Gunakan Future.delayed agar popup tertutup dulu sebelum navigasi
                            Future.delayed(const Duration(seconds: 0), () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => FormScreen(isEdit: true, wisata: data[i]),
                                ),
                              );
                            });
                          },
                        ),
                        PopupMenuItem(
                          child: const ListTile(
                            leading: Icon(Icons.delete, color: Colors.red),
                            title: Text("Hapus"),
                            contentPadding: EdgeInsets.zero,
                          ),
                          onTap: () {
                            Future.delayed(const Duration(seconds: 0), () {
                              _showDeleteConfirm(context, wisataProv, data[i].id);
                            });
                          },
                        ),
                      ],
                    ),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => DetailScreen(wisata: data[i]),
                      ),
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const FormScreen(isEdit: false)),
        ),
        backgroundColor: Colors.blue,
        icon: const Icon(Icons.add, color: Colors.white),
        label: const Text("Tambah Wisata", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
      ),
    );
  }

  void _showDeleteConfirm(BuildContext context, WisataProvider prov, String id) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
        title: const Text("Hapus Data?"),
        content: const Text("Tindakan ini tidak dapat dibatalkan."),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx), child: const Text("Batal")),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red, foregroundColor: Colors.white),
            onPressed: () {
              prov.hapusWisata(id);
              Navigator.pop(ctx);
            },
            child: const Text("Hapus"),
          ),
        ],
      ),
    );
  }
}