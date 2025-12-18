class Wisata {
  final String id;
  final String nama;
  final String lokasi;
  final String deskripsi;
  final String imageUrl;
  final double rating;
  final int harga;

  Wisata({
    required this.id,
    required this.nama,
    required this.lokasi,
    required this.deskripsi,
    required this.imageUrl,
    required this.rating,
    required this.harga,
  });

  // Getter untuk gambar cadangan jika URL kosong atau rusak
  String get validImageUrl {
    if (imageUrl.isEmpty || !imageUrl.startsWith('http')) {
      return 'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=500&q=80';
    }
    return imageUrl;
  }
}