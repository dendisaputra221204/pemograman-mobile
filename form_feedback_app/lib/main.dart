import 'package:flutter/material.dart';

// --- MAIN APPLICATION ---
void main() {
  runApp(const FormFeedbackApp());
}

class FormFeedbackApp extends StatelessWidget {
  const FormFeedbackApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Form Feedback App',
      debugShowCheckedModeBanner: false,
      // Menggunakan tema yang lebih terorganisir
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.teal),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.teal,
          foregroundColor: Colors.white,
        ),
      ),
      home: const FeedbackFormScreen(),
    );
  }
}

// --- FORM SCREEN (STATEFUL) ---

/// Halaman utama untuk pengisian formulir feedback.
class FeedbackFormScreen extends StatefulWidget {
  const FeedbackFormScreen({super.key});

  @override
  State<FeedbackFormScreen> createState() => _FeedbackFormScreenState();
}

class _FeedbackFormScreenState extends State<FeedbackFormScreen> {
  final _formKey = GlobalKey<FormState>();
  String _name = '';
  String _comment = '';
  int _rating = 0;

  void _submitForm() {
    // Memastikan rating diisi minimal 1, selain validasi form lainnya
    if (_formKey.currentState!.validate()) {
      if (_rating == 0) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Mohon berikan rating bintang (minimal 1).')),
        );
        return;
      }

      _formKey.currentState!.save();

      // Pindah ke halaman hasil
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => FeedbackResultScreen(
            name: _name,
            comment: _comment,
            rating: _rating,
          ),
        ),
      );
    }
  }

  // Metode untuk membangun rating star
  Widget _buildStarRating() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(5, (index) {
        final starValue = index + 1;
        return StarIconButton(
          value: starValue,
          currentRating: _rating,
          onTap: () {
            setState(() {
              _rating = starValue;
            });
          },
        );
      }),
    );
  }

  // Menggunakan Final untuk Widget yang tidak berubah
  final _titleWidget = const Text(
    "Berikan Feedback Anda 💬",
    style: TextStyle(
      fontSize: 24,
      fontWeight: FontWeight.bold,
      color: Colors.teal,
    ),
  );

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text("Formulir Feedback"),
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          // Menggunakan `FormCard` untuk memisahkan UI card utama
          child: FormCard(
            formKey: _formKey,
            title: _titleWidget,
            children: [
              // Widget Input Nama
              FeedbackTextField(
                labelText: "Nama",
                icon: Icons.person_outline,
                validator: (value) =>
                    value == null || value.isEmpty ? "Masukkan nama Anda" : null,
                onSaved: (value) => _name = value!,
              ),
              const SizedBox(height: 16),

              // Widget Input Komentar
              FeedbackTextField(
                labelText: "Komentar",
                icon: Icons.comment_outlined,
                maxLines: 4,
                validator: (value) =>
                    value == null || value.isEmpty ? "Masukkan komentar Anda" : null,
                onSaved: (value) => _comment = value!,
              ),
              const SizedBox(height: 24),

              // Widget Rating Bintang
              const Text(
                "Rating Anda:",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
              ),
              const SizedBox(height: 8),
              _buildStarRating(),
              const SizedBox(height: 24),

              // Tombol Kirim
              SubmitButton(onPressed: _submitForm),
            ],
          ),
        ),
      ),
    );
  }
}

// --- WIDGET KOMPONEN TERPISAH (Reusable Widgets) ---

/// Star Icon Button untuk memilih rating.
class StarIconButton extends StatelessWidget {
  final int value;
  final int currentRating;
  final VoidCallback onTap;

  const StarIconButton({
    super.key,
    required this.value,
    required this.currentRating,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: onTap,
      icon: Icon(
        value <= currentRating ? Icons.star : Icons.star_border,
        color: Colors.amber.shade700,
        size: 36,
      ),
      tooltip: '$value Bintang',
    );
  }
}

/// Widget input teks yang sudah distyle.
class FeedbackTextField extends StatelessWidget {
  final String labelText;
  final IconData icon;
  final String? Function(String?)? validator;
  final void Function(String?)? onSaved;
  final int maxLines;

  const FeedbackTextField({
    super.key,
    required this.labelText,
    required this.icon,
    this.validator,
    this.onSaved,
    this.maxLines = 1,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: labelText,
        prefixIcon: Icon(icon),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.teal, width: 1.5),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: Colors.teal, width: 2.5),
        ),
      ),
      validator: validator,
      onSaved: onSaved,
    );
  }
}

/// Card pembungkus untuk formulir.
class FormCard extends StatelessWidget {
  final GlobalKey<FormState> formKey;
  final Widget title;
  final List<Widget> children;

  const FormCard({
    super.key,
    required this.formKey,
    required this.title,
    required this.children,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(25),
      ),
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              title,
              const SizedBox(height: 25),
              ...children,
            ],
          ),
        ),
      ),
    );
  }
}

/// Tombol submit yang sudah distyle.
class SubmitButton extends StatelessWidget {
  final VoidCallback onPressed;

  const SubmitButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onPressed,
      icon: const Icon(Icons.send_rounded),
      label: const Text(
        "Kirim Feedback",
        style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
      ),
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.teal.shade700,
        foregroundColor: Colors.white,
        minimumSize: const Size(double.infinity, 52),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        elevation: 5,
      ),
    );
  }
}

// --- RESULT SCREEN (STATELESS) ---

/// Halaman untuk menampilkan hasil feedback.
class FeedbackResultScreen extends StatelessWidget {
  final String name;
  final String comment;
  final int rating;

  const FeedbackResultScreen({
    super.key,
    required this.name,
    required this.comment,
    required this.rating,
  });

  // Metode untuk membangun baris hasil
  Widget _buildResultRow(String title, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "$title:",
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.teal),
          ),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontSize: 16, color: Colors.black87),
          ),
          const Divider(color: Colors.black12, height: 16),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.teal.shade50,
      appBar: AppBar(
        title: const Text("Hasil Feedback"),
      ),
      body: Center(
        child: Card(
          elevation: 10,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
          margin: const EdgeInsets.all(30),
          child: Padding(
            padding: const EdgeInsets.all(30.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "Terima kasih atas feedback Anda! 🎉",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Colors.teal,
                  ),
                ),
                const SizedBox(height: 25),
                _buildResultRow("Nama Pengguna", name),
                _buildResultRow("Komentar", comment),
                const Text(
                  "Rating Diberikan:",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.teal),
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(
                    rating,
                    (index) => Icon(Icons.star, color: Colors.amber.shade700, size: 36),
                  ),
                ),
                const SizedBox(height: 30),
                // Tombol Kembali
                ElevatedButton.icon(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_rounded),
                  label: const Text("Kembali ke Formulir"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.teal.shade700,
                    foregroundColor: Colors.white,
                    minimumSize: const Size(double.infinity, 52),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    elevation: 5,
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}