// ========== IMPORT PACKAGE - Jangan ubah bagian ini ==========
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/home_screen.dart';

// ========== MAIN FUNCTION - Entry point aplikasi ==========
void main() {
  WidgetsFlutterBinding.ensureInitialized(); // Inisialisasi Flutter binding
  // ========== SYSTEM UI OVERLAY STYLE - Konfigurasi status bar dan navigation bar ==========
  // Edit style status bar dan navigation bar di sini
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors
          .transparent, // Edit warna status bar (transparent = tidak terlihat)
      statusBarIconBrightness:
          Brightness.light, // Edit kecerahan icon status bar (light/dark)
      systemNavigationBarColor: Colors.white, // Edit warna navigation bar
      systemNavigationBarIconBrightness:
          Brightness.dark, // Edit kecerahan icon navigation bar
    ),
  );
  runApp(const MyShopApp()); // Jalankan aplikasi
}

// ========== MY SHOP APP - Widget utama aplikasi ==========
class MyShopApp extends StatelessWidget {
  const MyShopApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'MyShop Mini', // Edit nama aplikasi
      debugShowCheckedModeBanner:
          false, // Edit untuk menampilkan/menyembunyikan banner debug
      theme: ThemeData(
        useMaterial3: true, // Gunakan Material Design 3
        // ========== COLOR SCHEME - Skema warna aplikasi ==========
        // Edit warna utama aplikasi di sini
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF667EEA), // Edit warna seed (warna utama)
          brightness: Brightness.light, // Edit brightness (light/dark)
        ),
        scaffoldBackgroundColor: Colors.white, // Edit warna background scaffold
        // ========== TEXT THEME - Tema teks aplikasi ==========
        // Edit style teks untuk berbagai ukuran di sini
        textTheme: const TextTheme(
          displayLarge: TextStyle(
            fontSize: 32, // Edit ukuran font
            fontWeight: FontWeight.bold, // Edit ketebalan font
            letterSpacing: -0.5, // Edit jarak antar huruf
          ),
          displayMedium: TextStyle(
            fontSize: 28, // Edit ukuran font
            fontWeight: FontWeight.bold, // Edit ketebalan font
            letterSpacing: -0.5, // Edit jarak antar huruf
          ),
          displaySmall: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ), // Edit ukuran dan ketebalan
          headlineMedium: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w600,
          ), // Edit ukuran dan ketebalan
          bodyLarge: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.normal,
          ), // Edit ukuran dan ketebalan
          bodyMedium: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.normal,
          ), // Edit ukuran dan ketebalan
        ),
        // ========== CARD THEME - Tema card aplikasi ==========
        // Edit style card default di sini
        cardTheme: CardThemeData(
          elevation: 0, // Edit elevation card (tinggi shadow)
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20), // Edit border radius card
          ),
        ),
        // ========== APP BAR THEME - Tema app bar aplikasi ==========
        // Edit style app bar default di sini
        appBarTheme: const AppBarTheme(
          elevation: 0, // Edit elevation app bar (tinggi shadow)
          centerTitle: true, // Edit posisi title (true = tengah, false = kiri)
          backgroundColor: Colors.transparent, // Edit warna background app bar
        ),
      ),
      home: const HomeScreen(), // Edit screen awal aplikasi
    );
  }
}
