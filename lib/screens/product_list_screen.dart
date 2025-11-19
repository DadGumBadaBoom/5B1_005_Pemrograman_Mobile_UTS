// ========== IMPORT PACKAGE - Jangan ubah bagian ini ==========
import 'dart:async';
import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';
import '../data/shop_data.dart';
import 'product_detail_screen.dart';

// ========== CLASS PRODUCT LIST SCREEN - Screen untuk menampilkan daftar produk ==========
// Edit parameter category jika ingin mengubah cara kategori diteruskan
class ProductListScreen extends StatefulWidget {
  final Category category; // Kategori yang akan ditampilkan produknya

  const ProductListScreen({super.key, required this.category});

  @override
  State<ProductListScreen> createState() => _ProductListScreenState();
}

// ========== STATE CLASS - Kelola state dan logika screen ==========
class _ProductListScreenState extends State<ProductListScreen> {
  // Controller untuk search bar - Edit jika ingin mengubah cara pencarian
  final TextEditingController _searchController = TextEditingController();
  // List produk yang sudah difilter - Berubah otomatis saat pencarian
  List<Product> _filteredProducts = [];
  // Timer untuk debounce search - Mencegah rebuild berlebihan
  Timer? _debounceTimer;

  // ========== INIT STATE - Inisialisasi saat screen pertama kali dibuka ==========
  @override
  void initState() {
    super.initState();
    // Ambil produk berdasarkan kategori
    _filteredProducts = getProductsByCategory(widget.category.id);
    // Tambahkan listener untuk search bar dengan debounce
    _searchController.addListener(_onSearchChanged);
  }

  // ========== DISPOSE - Membersihkan resource saat screen ditutup ==========
  @override
  void dispose() {
    _debounceTimer?.cancel(); // Batalkan timer jika masih berjalan
    _searchController.dispose(); // Hapus controller untuk mencegah memory leak
    super.dispose();
  }

  // ========== ON SEARCH CHANGED - Handler untuk perubahan teks search dengan debounce ==========
  // Debounce mencegah filter dipanggil terlalu sering saat user mengetik
  void _onSearchChanged() {
    // Batalkan timer sebelumnya jika ada
    _debounceTimer?.cancel();
    // Buat timer baru dengan delay 300ms
    _debounceTimer = Timer(const Duration(milliseconds: 300), () {
      _filterProducts();
    });
  }

  // ========== FILTER PRODUCTS - Fungsi untuk memfilter produk berdasarkan pencarian ==========
  // Edit fungsi ini jika ingin mengubah logika pencarian (misalnya search by price, dll)
  void _filterProducts() {
    final query = _searchController.text.toLowerCase(); // Ambil teks pencarian
    setState(() {
      if (query.isEmpty) {
        // Jika pencarian kosong, tampilkan semua produk kategori
        _filteredProducts = getProductsByCategory(widget.category.id);
      } else {
        // Filter produk yang namanya mengandung teks pencarian
        _filteredProducts = getProductsByCategory(widget.category.id)
            .where((product) => product.name.toLowerCase().contains(query))
            .toList();
      }
    });
  }

  // ========== GET CATEGORY COLORS - Mendapatkan warna gradient berdasarkan kategori ==========
  // Edit warna gradient di sini untuk setiap kategori
  List<Color> _getCategoryColors() {
    final gradients = {
      '1': [
        const Color(0xFFFF6B35),
        const Color(0xFFFFA726),
      ], // Makanan - Orange gradient
      '2': [
        const Color(0xFF42A5F5),
        const Color(0xFF26C6DA),
      ], // Minuman - Blue gradient
      '3': [
        const Color(0xFF7E57C2),
        const Color(0xFF5C6BC0),
      ], // Elektronik - Purple gradient
    };
    // Kembalikan warna sesuai kategori, atau default orange jika tidak ditemukan
    return gradients[widget.category.id] ??
        [const Color(0xFFFF6B35), const Color(0xFFFFA726)];
  }

  // ========== BUILD METHOD - Membangun UI screen ==========
  @override
  Widget build(BuildContext context) {
    final colors = _getCategoryColors(); // Ambil warna gradient kategori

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
              colors[0].withValues(
                alpha: 0.05,
              ), // Warna pertama dengan transparansi
              const Color(0xFFFFF8F0), // Warna kedua
              Colors.white, // Warna ketiga
            ],
            stops: const [0.0, 0.3, 1.0], // Edit posisi warna (0.0-1.0)
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ========== APPBAR - Header dengan tombol back dan judul ==========
              // Edit padding, warna, dan style di sini
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  24,
                  20,
                  24,
                  16,
                ), // Edit padding (kiri, atas, kanan, bawah)
                child: Row(
                  children: [
                    // Tombol back - Edit style dan warna di sini
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white, // Edit warna background tombol
                        borderRadius: BorderRadius.circular(
                          12,
                        ), // Edit border radius
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(
                              alpha: 0.05,
                            ), // Edit warna shadow
                            blurRadius: 10, // Edit blur shadow
                            offset: const Offset(0, 2), // Edit posisi shadow
                          ),
                        ],
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.arrow_back_ios_new, // Edit icon back
                          color: Color(0xFF2D3436), // Edit warna icon
                          size: 20, // Edit ukuran icon
                        ),
                        onPressed: () =>
                            Navigator.pop(context), // Aksi saat tombol diklik
                      ),
                    ),
                    const SizedBox(
                      width: 16,
                    ), // Edit jarak antara tombol dan teks
                    // Judul dan jumlah produk - Edit style teks di sini
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.category.name, // Nama kategori
                            style: const TextStyle(
                              fontSize: 24, // Edit ukuran font
                              fontWeight:
                                  FontWeight.bold, // Edit ketebalan font
                              color: Color(0xFF2D3436), // Edit warna teks
                              letterSpacing: -0.5, // Edit jarak antar huruf
                            ),
                          ),
                          Text(
                            '${_filteredProducts.length} produk tersedia', // Jumlah produk
                            style: TextStyle(
                              fontSize: 13, // Edit ukuran font
                              color: Colors.grey[600], // Edit warna teks
                              fontWeight:
                                  FontWeight.w500, // Edit ketebalan font
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // ========== SEARCH BAR - Bar pencarian produk ==========
              // Edit style, placeholder, dan warna di sini
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                ), // Edit padding horizontal
                child: Container(
                  decoration: BoxDecoration(
                    color: Colors.white, // Edit warna background
                    borderRadius: BorderRadius.circular(
                      16,
                    ), // Edit border radius
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(
                          alpha: 0.05,
                        ), // Edit warna shadow
                        blurRadius: 10, // Edit blur shadow
                        offset: const Offset(0, 2), // Edit posisi shadow
                      ),
                    ],
                  ),
                  child: ValueListenableBuilder<TextEditingValue>(
                    valueListenable: _searchController,
                    builder: (context, value, child) {
                      return TextField(
                        controller: _searchController,
                        style: const TextStyle(
                          color: Color(0xFF2D3436), // Edit warna teks input
                          fontSize: 15, // Edit ukuran font input
                        ),
                        decoration: InputDecoration(
                          hintText: 'Cari produk...', // Edit placeholder text
                          hintStyle: TextStyle(
                            color: Colors.grey[400],
                          ), // Edit warna placeholder
                          prefixIcon: Icon(
                            Icons.search,
                            color: colors[0],
                          ), // Edit icon search
                          suffixIcon: value.text.isNotEmpty
                              ? IconButton(
                                  icon: Icon(
                                    Icons.clear, // Icon clear
                                    color: Colors
                                        .grey[400], // Edit warna icon clear
                                  ),
                                  onPressed: () {
                                    _searchController
                                        .clear(); // Hapus teks pencarian
                                  },
                                )
                              : null,
                          border: InputBorder.none, // Hapus border default
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 20, // Edit padding horizontal
                            vertical: 16, // Edit padding vertical
                          ),
                        ),
                      );
                    },
                  ),
                ),
              ),

              const SizedBox(
                height: 24,
              ), // Edit jarak antara search bar dan grid
              // ========== PRODUCT GRID - Grid daftar produk ==========
              Expanded(
                child: _filteredProducts.isEmpty
                    ? // ========== EMPTY STATE - Tampilan saat tidak ada produk ==========
                      // Edit icon, teks, dan style di sini
                      Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              Icons.search_off, // Edit icon empty state
                              size: 64, // Edit ukuran icon
                              color: Colors.grey[300], // Edit warna icon
                            ),
                            const SizedBox(height: 16), // Edit jarak
                            Text(
                              'Produk tidak ditemukan', // Edit teks pesan
                              style: TextStyle(
                                fontSize: 16, // Edit ukuran font
                                color: Colors.grey[600], // Edit warna teks
                                fontWeight:
                                    FontWeight.w500, // Edit ketebalan font
                              ),
                            ),
                          ],
                        ),
                      )
                    : // ========== PRODUCT GRID VIEW - Grid produk ==========
                      // Edit jumlah kolom, spacing, dan animasi di sini
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                        ), // Edit padding horizontal
                        child: GridView.builder(
                          physics:
                              const BouncingScrollPhysics(), // Edit efek scroll
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount:
                                3, // Edit jumlah kolom (ubah ke 2 untuk 2 kolom)
                            crossAxisSpacing: 10, // Edit jarak antar kolom
                            mainAxisSpacing: 5, // Edit jarak antar baris
                            childAspectRatio:
                                0.72, // Edit rasio tinggi/lebar card (lebih kecil = lebih tinggi)
                          ),
                          itemCount: _filteredProducts.length, // Jumlah produk
                          itemBuilder: (context, index) {
                            // ========== ANIMASI CARD - Animasi muncul card ==========
                            // Edit durasi dan curve animasi di sini
                            return TweenAnimationBuilder<double>(
                              tween: Tween(begin: 0.0, end: 1.0),
                              duration: Duration(
                                milliseconds:
                                    200 +
                                    (index *
                                        50), // Edit durasi animasi (delay per item)
                              ),
                              curve: Curves.easeOutBack, // Edit jenis animasi
                              builder: (context, value, child) {
                                return Transform.scale(
                                  scale: value, // Skala animasi
                                  child: Opacity(
                                    opacity: value, // Opacity animasi
                                    child: _ProductCard(
                                      product:
                                          _filteredProducts[index], // Data produk
                                      index: index, // Index produk
                                      categoryColors: colors, // Warna kategori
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
    );
  }
}

// ========== PRODUCT CARD WIDGET - Card untuk menampilkan produk ==========
// Edit parameter jika ingin menambahkan data lain ke card
class _ProductCard extends StatefulWidget {
  final Product product; // Data produk yang ditampilkan
  final int index; // Index produk (untuk animasi)
  final List<Color> categoryColors; // Warna gradient kategori

  const _ProductCard({
    required this.product,
    required this.index,
    required this.categoryColors,
  });

  @override
  State<_ProductCard> createState() => _ProductCardState();
}

// ========== PRODUCT CARD STATE - State untuk animasi dan interaksi card ==========
class _ProductCardState extends State<_ProductCard>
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
  }

  // ========== DISPOSE - Membersihkan animasi controller ==========
  @override
  void dispose() {
    _hoverController.dispose(); // Hapus controller
    super.dispose();
  }

  // ========== FORMAT PRICE - Format harga menjadi format Rupiah ==========
  // Edit format harga di sini jika ingin mengubah cara penulisan (misalnya tambah koma)
  String _formatPrice(double price) {
    // Validasi untuk harga negatif atau nol
    if (price <= 0) {
      return 'Rp 0';
    }
    // Format: Rp 15.000 (dengan titik sebagai pemisah ribuan)
    final priceString = price.toStringAsFixed(0);
    // Tambahkan titik sebagai pemisah ribuan
    final formattedPrice = priceString.replaceAllMapped(
      RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'),
      (Match m) => '${m[1]}.',
    );
    return 'Rp $formattedPrice';
  }

  // ========== BUILD METHOD - Membangun UI card produk ==========
  @override
  Widget build(BuildContext context) {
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
        // Navigasi ke detail produk - Edit animasi transisi di sini
        Navigator.push(
          context,
          PageRouteBuilder(
            pageBuilder: (context, animation, secondaryAnimation) =>
                ProductDetailScreen(product: widget.product),
            transitionsBuilder:
                (context, animation, secondaryAnimation, child) {
                  return SlideTransition(
                    position:
                        Tween<Offset>(
                          begin: const Offset(
                            0.0,
                            1.0,
                          ), // Edit posisi awal (dari bawah)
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
          // Edit scale saat ditekan (0.95 = mengecil 5%)
          final scale = _isPressed ? 0.95 : 1.0;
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
                    color: widget.categoryColors[0].withValues(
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ========== ICON SECTION - Bagian icon produk ==========
                  // Edit ukuran, padding, dan gradient di sini
                  Expanded(
                    flex:
                        3, // Edit proporsi tinggi icon section (3 dari total 5)
                    child: Container(
                      width: double.infinity,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft, // Edit arah gradient
                          end: Alignment.bottomRight, // Edit arah gradient
                          colors: [
                            widget.categoryColors[0].withValues(
                              alpha: 0.1,
                            ), // Warna pertama (transparan)
                            widget.categoryColors[1].withValues(
                              alpha: 0.05,
                            ), // Warna kedua (transparan)
                          ],
                        ),
                        borderRadius: const BorderRadius.only(
                          topLeft: Radius.circular(
                            20,
                          ), // Edit border radius kiri atas
                          topRight: Radius.circular(
                            20,
                          ), // Edit border radius kanan atas
                        ),
                      ),
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.all(
                            16,
                          ), // Edit padding icon container
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: widget
                                  .categoryColors, // Gradient warna kategori
                            ),
                            borderRadius: BorderRadius.circular(
                              16,
                            ), // Edit border radius icon
                            boxShadow: [
                              BoxShadow(
                                color: widget.categoryColors[0].withValues(
                                  alpha: 0.3, // Edit transparansi shadow
                                ),
                                blurRadius: 15, // Edit blur shadow
                                offset: const Offset(
                                  0,
                                  5,
                                ), // Edit posisi shadow
                              ),
                            ],
                          ),
                          child: Icon(
                            widget.product.icon, // Icon produk
                            size: 40, // Edit ukuran icon
                            color: Colors.white, // Edit warna icon
                          ),
                        ),
                      ),
                    ),
                  ),
                  // ========== PRODUCT INFO SECTION - Bagian info produk (nama dan harga) ==========
                  // Edit padding, font size, dan layout di sini
                  Expanded(
                    flex:
                        2, // Edit proporsi tinggi info section (2 dari total 5)
                    child: Padding(
                      padding: const EdgeInsets.all(
                        14,
                      ), // Edit padding info section
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          // Nama produk - Edit style teks di sini
                          Text(
                            widget.product.name, // Nama produk
                            style: const TextStyle(
                              fontSize: 14, // Edit ukuran font
                              fontWeight:
                                  FontWeight.bold, // Edit ketebalan font
                              color: Color(0xFF2D3436), // Edit warna teks
                              height: 1.2, // Edit tinggi baris
                            ),
                            maxLines: 2, // Edit maksimal baris (2 baris)
                            overflow:
                                TextOverflow.ellipsis, // Edit overflow behavior
                          ),
                          // Harga dan arrow - Edit style dan layout di sini
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              // Harga produk
                              Flexible(
                                child: Text(
                                  _formatPrice(
                                    widget.product.price,
                                  ), // Harga yang sudah diformat
                                  style: TextStyle(
                                    fontSize: 16, // Edit ukuran font harga
                                    fontWeight:
                                        FontWeight.bold, // Edit ketebalan font
                                    color: widget
                                        .categoryColors[0], // Edit warna harga (sesuai kategori)
                                  ),
                                  maxLines: 1, // Maksimal 1 baris
                                  overflow: TextOverflow
                                      .ellipsis, // Overflow dengan ellipsis
                                ),
                              ),
                              // Arrow indicator - Edit style dan ukuran di sini
                              Container(
                                padding: const EdgeInsets.all(
                                  6,
                                ), // Edit padding arrow
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: widget
                                        .categoryColors, // Gradient warna kategori
                                  ),
                                  borderRadius: BorderRadius.circular(
                                    8,
                                  ), // Edit border radius
                                ),
                                child: const Icon(
                                  Icons.arrow_forward, // Edit icon arrow
                                  size: 16, // Edit ukuran icon
                                  color: Colors.white, // Edit warna icon
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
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
