// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:biodata2_app/main.dart';

// lib/detail_screen.dart

import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  // Ini adalah widget halaman kedua Anda
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Scaffold adalah kerangka dasar untuk sebuah halaman (memiliki AppBar dan Body)
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Profil'),
        // Anda tidak perlu tombol kembali di sini, karena Scaffold otomatis menambahkannya
        // ketika Anda menggunakan Navigator.push
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            const Text(
              'Ini adalah Halaman Detail!',
              style: TextStyle(fontSize: 24),
            ),
            const SizedBox(height: 20),

            // Tambahkan tombol untuk kembali secara manual (jika diperlukan)
            ElevatedButton(
              onPressed: () {
                // Perintah untuk kembali ke halaman sebelumnya (pop dari stack)
                Navigator.pop(context);
              },
              child: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}

void main() {
  testWidgets('Counter increments smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Verify that our counter starts at 0.
    expect(find.text('0'), findsOneWidget);
    expect(find.text('1'), findsNothing);

    // Tap the '+' icon and trigger a frame.
    await tester.tap(find.byIcon(Icons.add));
    await tester.pump();

    // Verify that our counter has incremented.
    expect(find.text('0'), findsNothing);
    expect(find.text('1'), findsOneWidget);
  });
}
