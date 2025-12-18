
// Kelas model untuk merepresentasikan satu catatan
class Note {
  final String title;
  final String content;

  Note({
    required this.title,
    required this.content,
  });

  // Metode untuk mengkonversi objek Note menjadi Map (berguna untuk penyimpanan)
  Map<String, dynamic> toMap() {
    return {
      'title': title,
      'content': content,
    };
  }

  // Factory constructor untuk membuat objek Note dari Map
  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      title: map['title'] ?? '',
      content: map['content'] ?? '',
    );
  }
}