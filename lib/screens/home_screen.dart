// ========== IMPORT PACKAGE - Jangan ubah bagian ini ==========
import 'package:flutter/material.dart';
import '../models/category.dart';
import '../data/shop_data.dart';
import 'product_list_screen.dart';

// ========== CLASS HOME SCREEN - Screen utama aplikasi (menampilkan kategori) ==========
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

// ========== STATE CLASS - Kelola state dan animasi screen ==========
class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _fadeController; // Controller untuk animasi fade
  late Animation<double> _fadeAnimation; // Animasi fade (menghilang/muncul)

  // ========== INIT STATE - Inisialisasi animasi saat screen pertama kali dibuka ==========
  @override
  void initState() {
    super.initState();
    // Setup fade animation controller - Edit durasi animasi di sini
    _fadeController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800), // Edit durasi animasi
    );
    _fadeAnimation = CurvedAnimation(
      parent: _fadeController,
      curve: Curves
          .easeOut, // Edit jenis animasi (Curves.easeOut, Curves.easeIn, dll)
    );
    _fadeController.forward(); // Jalankan animasi
  }

  // ========== DISPOSE - Membersihkan animasi controller ==========
  @override
  void dispose() {
    _fadeController.dispose(); // Hapus controller untuk mencegah memory leak
    super.dispose();
  }

  // ========== BUILD METHOD - Membangun UI screen ==========
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Edit background color di sini
      backgroundColor: const Color(0xFFF8F9FA),
      body: Container(
        // Edit gradient background di sini
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft, // Edit arah gradient
            end: Alignment.bottomRight, // Edit arah gradient
            colors: [
              const Color(0xFFFFF8F0), // Warna pertama
              const Color(0xFFFFFBF5), // Warna kedua
              Colors.white, // Warna ketiga
            ],
            stops: const [0.0, 0.5, 1.0], // Edit posisi warna (0.0-1.0)
          ),
        ),
        child: SafeArea(
          child: FadeTransition(
            opacity: _fadeAnimation, // Terapkan animasi fade
            child: Column(
              children: [
                // ========== APPBAR - Header dengan logo dan greeting ==========
                // Edit padding, warna, dan style di sini
                Padding(
                  padding: const EdgeInsets.fromLTRB(
                    24,
                    20,
                    24,
                    16,
                  ), // Edit padding (kiri, atas, kanan, bawah)
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              // Icon logo - Edit style dan warna di sini
                              Container(
                                padding: const EdgeInsets.all(
                                  8,
                                ), // Edit padding icon
                                decoration: BoxDecoration(
                                  color: const Color(
                                    0xFFFF6B35,
                                  ), // Edit warna background icon
                                  borderRadius: BorderRadius.circular(
                                    12,
                                  ), // Edit border radius
                                ),
                                child: const Icon(
                                  Icons.restaurant_menu, // Edit icon logo
                                  color: Colors.white, // Edit warna icon
                                  size: 20, // Edit ukuran icon
                                ),
                              ),
                              const SizedBox(
                                width: 12,
                              ), // Edit jarak antara icon dan teks
                              // Nama aplikasi - Edit style teks di sini
                              const Text(
                                'MyShop', // Edit nama aplikasi
                                style: TextStyle(
                                  fontSize: 28, // Edit ukuran font
                                  fontWeight:
                                      FontWeight.bold, // Edit ketebalan font
                                  color: Color(0xFF2D3436), // Edit warna teks
                                  letterSpacing: -0.5, // Edit jarak antar huruf
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 4,
                          ), // Edit jarak antara nama dan greeting
                          // Greeting text - Edit style teks di sini
                          Text(
                            'Selamat datang! 👋', // Edit teks greeting
                            style: TextStyle(
                              fontSize: 14, // Edit ukuran font
                              color: Colors.grey[600], // Edit warna teks
                              fontWeight:
                                  FontWeight.w500, // Edit ketebalan font
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // ========== HEADER SECTION - Judul "Kategori Produk" ==========
                // Edit style dan warna di sini
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                  ), // Edit padding horizontal
                  child: Row(
                    children: [
                      // Garis vertikal dekoratif - Edit ukuran dan warna di sini
                      Container(
                        width: 4, // Edit lebar garis
                        height: 24, // Edit tinggi garis
                        decoration: BoxDecoration(
                          gradient: const LinearGradient(
                            colors: [
                              Color(0xFFFF6B35),
                              Color(0xFFFFA726),
                            ], // Edit warna gradient
                          ),
                          borderRadius: BorderRadius.circular(
                            2,
                          ), // Edit border radius
                        ),
                      ),
                      const SizedBox(
                        width: 12,
                      ), // Edit jarak antara garis dan teks
                      // Judul kategori - Edit style teks di sini
                      const Text(
                        'Kategori Produk', // Edit teks judul
                        style: TextStyle(
                          fontSize: 22, // Edit ukuran font
                          fontWeight: FontWeight.bold, // Edit ketebalan font
                          color: Color(0xFF2D3436), // Edit warna teks
                          letterSpacing: -0.5, // Edit jarak antar huruf
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24), // Edit jarak antara header dan grid
                // ========== CATEGORY GRID - Grid daftar kategori ==========
                // Edit jumlah kolom, spacing, dan animasi di sini
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                    ), // Edit padding horizontal
                    child: GridView.builder(
                      physics:
                          const BouncingScrollPhysics(), // Edit efek scroll
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount:
                            3, // Edit jumlah kolom (ubah ke 2 untuk 2 kolom)
                        crossAxisSpacing: 25, // Edit jarak antar kolom
                        mainAxisSpacing: 10, // Edit jarak antar baris
                        childAspectRatio:
                            1.0, // Edit rasio tinggi/lebar card (1.0 = persegi)
                      ),
                      itemCount: categories.length, // Jumlah kategori
                      itemBuilder: (context, index) {
                        // ========== ANIMASI CARD - Animasi muncul card ==========
                        // Edit durasi dan curve animasi di sini
                        return TweenAnimationBuilder<double>(
                          tween: Tween(begin: 0.0, end: 1.0),
                          duration: Duration(
                            milliseconds: 300 + (index * 100),
                          ), // Edit durasi animasi (delay per item)
                          curve: Curves.easeOutBack, // Edit jenis animasi
                          builder: (context, value, child) {
                            return Transform.scale(
                              scale: value, // Skala animasi
                              child: Opacity(
                                opacity: value, // Opacity animasi
                                child: _CategoryCard(
                                  category: categories[index], // Data kategori
                                  index: index, // Index kategori
                                ),
                              ),
                            );
                          },
                        );
                      },
                    ),
                  ),
                ),

                const SizedBox(height: 20), // Edit jarak bawah
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ========== CATEGORY CARD WIDGET - Card untuk menampilkan kategori ==========
// Edit parameter jika ingin menambahkan data lain ke card
class _CategoryCard extends StatefulWidget {
  final Category category; // Data kategori yang ditampilkan
  final int index; // Index kategori (untuk animasi dan warna)

  const _CategoryCard({required this.category, required this.index});

  @override
  State<_CategoryCard> createState() => _CategoryCardState();
}

// ========== CATEGORY CARD STATE - State untuk animasi dan interaksi card ==========
class _CategoryCardState extends State<_CategoryCard>
    with SingleTickerProviderStateMixin {
  late AnimationController _hoverController; // Controller untuk animasi hover
  bool _isPressed = false; // Status apakah card sedang ditekan

  // ========== INIT STATE - Inisialisasi animasi controller ==========
  @override
  void initState() {
    super.initState();
    _hoverController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200), // Edit durasi animasi hover
    );
    // Inisialisasi controller ke nilai awal (0.0 = tidak hover)
    _hoverController.value = 0.0;
  }

  // ========== DISPOSE - Membersihkan animasi controller ==========
  @override
  void dispose() {
    _hoverController.dispose(); // Hapus controller
    super.dispose();
  }

  // ========== GET CATEGORY COLORS - Mendapatkan warna gradient berdasarkan index ==========
  // Edit warna gradient di sini untuk setiap kategori
  List<Color> _getCategoryColors(int index) {
    final gradients = [
      // Makanan - Orange/Red gradient
      [const Color(0xFFFF6B35), const Color(0xFFFFA726)],
      // Minuman - Blue/Cyan gradient
      [const Color(0xFF42A5F5), const Color(0xFF26C6DA)],
      // Elektronik - Purple/Indigo gradient
      [const Color(0xFF7E57C2), const Color(0xFF5C6BC0)],
    ];
    // Kembalikan warna berdasarkan index (modulo untuk loop)
    return gradients[index % gradients.length];
  }

  // ========== BUILD METHOD - Membangun UI card kategori ==========
  @override
  Widget build(BuildContext context) {
    final colors = _getCategoryColors(
      widget.index,
    ); // Ambil warna gradient kategori

    return GestureDetector(
      // ========== ON TAP DOWN - Saat card ditekan ==========
      onTapDown: (_) {
        setState(() => _isPressed = true); // Set status pressed
        _hoverController.reverse(); // Putar animasi mundur
      },
      // ========== ON TAP UP - Saat card dilepas ==========
      onTapUp: (_) {
        setState(() => _isPressed = false); // Reset status pressed
        _hoverController.forward(); // Putar animasi maju
        // Navigasi ke list produk - Edit animasi transisi di sini
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                ProductListScreen(category: widget.category),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return SlideTransition(
                    position:
                        Tween<Offset>(
                          begin: const Offset(
                            1.0,
                            0.0,
                          ), // Edit posisi awal (dari kanan)
                          end: Offset.zero, // Posisi akhir
                        ).animate(
                          CurvedAnimation(
                            parent: animation,
                            curve: Curves.easeOutCubic, // Edit jenis animasi
                          ),
                        ),
                    child: FadeTransition(
                      opacity: animation,
                      child: child,
                    ), // Fade effect
                  );
                },
            transitionDuration: const Duration(
              milliseconds: 300,
            ), // Edit durasi transisi
          ),
        );
      },
      // ========== ON TAP CANCEL - Saat tap dibatalkan ==========
      onTapCancel: () {
        setState(() => _isPressed = false); // Reset status pressed
        _hoverController.forward(); // Putar animasi maju
      },
      child: AnimatedBuilder(
        animation: _hoverController,
        builder: (context, child) {
          // Edit scale saat ditekan (0.95 = mengecil 5%) dan saat hover
          final scale = _isPressed
              ? 0.95 // Scale saat ditekan
              : 1.0 +
                    (_hoverController.value *
                        0.02); // Scale saat hover (sedikit membesar)
          return Transform.scale(
            scale: scale, // Terapkan scale
            child: Container(
              // ========== CARD CONTAINER - Container utama card ==========
              // Edit warna, border radius, dan shadow di sini
              decoration: BoxDecoration(
                color: Colors.white, // Edit warna background card
                borderRadius: BorderRadius.circular(20), // Edit border radius
                boxShadow: [
                  // Shadow pertama (warna kategori)
                  BoxShadow(
                    color: colors[0].withValues(
                      alpha: 0.15,
                    ), // Edit warna shadow
                    blurRadius: 20, // Edit blur shadow
                    offset: const Offset(0, 8), // Edit posisi shadow
                    spreadRadius: -5, // Edit spread shadow
                  ),
                  // Shadow kedua (hitam tipis)
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: 0.05,
                    ), // Edit warna shadow
                    blurRadius: 10, // Edit blur shadow
                    offset: const Offset(0, 4), // Edit posisi shadow
                  ),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // ========== ICON SECTION - Icon kategori dengan gradient background ==========
                  // Edit ukuran, padding, dan gradient di sini
                  Container(
                    width: 60, // Edit lebar icon container
                    height: 60, // Edit tinggi icon container
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft, // Edit arah gradient
                        end: Alignment.bottomRight, // Edit arah gradient
                        colors: colors, // Warna gradient kategori
                      ),
                      borderRadius: BorderRadius.circular(
                        16,
                      ), // Edit border radius
                      boxShadow: [
                        BoxShadow(
                          color: colors[0].withValues(
                            alpha: 0.3,
                          ), // Edit warna shadow
                          blurRadius: 12, // Edit blur shadow
                          offset: const Offset(0, 4), // Edit posisi shadow
                        ),
                      ],
                    ),
                    child: Icon(
                      widget.category.icon, // Icon kategori
                      size: 30, // Edit ukuran icon
                      color: Colors.white, // Edit warna icon
                    ),
                  ),
                  const SizedBox(height: 12), // Edit jarak antara icon dan nama
                  // ========== CATEGORY NAME - Nama kategori ==========
                  // Edit style teks di sini
                  Text(
                    widget.category.name, // Nama kategori
                    style: const TextStyle(
                      fontSize: 15, // Edit ukuran font
                      fontWeight: FontWeight.bold, // Edit ketebalan font
                      color: Color(0xFF2D3436), // Edit warna teks
                      letterSpacing: 0.2, // Edit jarak antar huruf
                    ),
                    textAlign: TextAlign.center, // Edit alignment teks
                  ),
                  const SizedBox(height: 8), // Edit jarak antara nama dan arrow
                  // ========== ARROW INDICATOR - Indikator panah ==========
                  // Edit style dan ukuran di sini
                  Container(
                    padding: const EdgeInsets.all(5), // Edit padding arrow
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        colors: colors,
                      ), // Gradient warna kategori
                      shape: BoxShape
                          .circle, // Edit shape (circle atau BoxShape.rectangle)
                    ),
                    child: const Icon(
                      Icons.arrow_forward, // Edit icon arrow
                      size: 14, // Edit ukuran icon
                      color: Colors.white, // Edit warna icon
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
