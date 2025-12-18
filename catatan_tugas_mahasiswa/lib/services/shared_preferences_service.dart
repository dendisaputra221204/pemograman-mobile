import 'package:shared_preferences/shared_preferences.dart';
import '../models/catatan.dart';

class SharedPrefService {
  static const String _notesKey = 'catatan_list';
  static const String _darkModeKey = 'dark_mode';

  // --- Catatan CRUD ---
  Future<List<Catatan>> loadNotes() async {
    final prefs = await SharedPreferences.getInstance();
    final notesString = prefs.getString(_notesKey) ?? '';
    return Catatan.decode(notesString);
  }

  Future<void> saveNotes(List<Catatan> notes) async {
    final prefs = await SharedPreferences.getInstance();
    final notesString = Catatan.encode(notes);
    await prefs.setString(_notesKey, notesString);
  }

  // --- Dark Mode Toggle ---
  Future<bool> loadThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_darkModeKey) ?? false; // Default: Light Mode (false)
  }

  Future<void> saveThemeMode(bool isDark) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_darkModeKey, isDark);
  }
}