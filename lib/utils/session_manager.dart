import 'package:shared_preferences/shared_preferences.dart';

/// Pengelola sesi login memakai Shared Preferences.
///
/// Token API disimpan saat login berhasil, dicek saat aplikasi dibuka
/// (splash screen), dan dihapus saat pengguna keluar akun.
class SessionManager {
  SessionManager._();

  /// Kunci penyimpanan token di Shared Preferences.
  static const String keyToken = 'token_api';

  /// Menyimpan token API setelah login berhasil.
  static Future<void> simpanToken(String token) async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.setString(keyToken, token);
  }

  /// Mengambil token yang tersimpan (null jika belum pernah login).
  static Future<String?> ambilToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString(keyToken);
  }

  /// Mengecek apakah pengguna sudah login (token tersedia).
  static Future<bool> sudahLogin() async => await ambilToken() != null;

  /// Menghapus token saat logout agar kembali ke halaman login.
  static Future<void> hapusToken() async {
    final SharedPreferences prefs = await SharedPreferences.getInstance();
    await prefs.remove(keyToken);
  }
}
