// ========== IMPORT PACKAGE - Jangan ubah bagian ini ==========
import 'package:flutter/material.dart';
import '../models/product.dart';

// ========== CLASS PRODUCT DETAIL SCREEN - Screen untuk menampilkan detail produk ==========
// Edit parameter product jika ingin mengubah cara produk diteruskan
class ProductDetailScreen extends StatefulWidget {
  final Product product; // Produk yang akan ditampilkan detailnya

  const ProductDetailScreen({super.key, required this.product});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

// ========== STATE CLASS - Kelola state dan animasi screen ==========
class _ProductDetailScreenState extends State<ProductDetailScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController; // Controller untuk semua animasi
  late Animation<double> _fadeAnimation; // Animasi fade (menghilang/muncul)
  late Animation<double> _scaleAnimation; // Animasi scale (membesar/mengecil)
  late Animation<Offset> _slideAnimation; // Animasi slide (geser)

  // ========== INIT STATE - Inisialisasi animasi saat screen pertama kali dibuka ==========
  @override
  void initState() {
    super.initState();
    // Setup animation controller - Edit durasi animasi di sini
    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800), // Edit durasi total animasi
    );

    // Setup fade animation - Edit interval dan curve di sini
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOut), // Edit interval (0.0-1.0) dan jenis animasi
      ),
    );

    // Setup scale animation - Edit interval, curve, dan nilai scale di sini
    _scaleAnimation = Tween<double>(begin: 0.5, end: 1.0).animate(
      // Edit begin (0.5 = mulai dari 50% ukuran) dan end (1.0 = ukuran normal)
      CurvedAnimation(
        parent: _animationController,
        curve: const Interval(0.0, 0.6, curve: Curves.easeOutBack), // Edit interval dan jenis animasi
      ),
    );

    // Setup slide animation - Edit interval, curve, dan posisi awal di sini
    _slideAnimation =
        Tween<Offset>(begin: const Offset(0, 0.3), end: Offset.zero).animate(
          // Edit begin (Offset(0, 0.3) = mulai dari 30% ke bawah) dan end (Offset.zero = posisi normal)
          CurvedAnimation(
            parent: _animationController,
            curve: const Interval(0.3, 1.0, curve: Curves.easeOut), // Edit interval dan jenis animasi
          ),
        );

    _animationController.forward(); // Jalankan animasi
  }

  // ========== DISPOSE - Membersihkan animasi controller ==========
  @override
  void dispose() {
    _animationController.dispose(); // Hapus controller untuk mencegah memory leak
    super.dispose();
  }

  // ========== FORMAT PRICE - Format harga menjadi format Rupiah ==========
  // Edit format harga di sini jika ingin mengubah cara penulisan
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

  // ========== GET CATEGORY COLORS - Mendapatkan warna gradient berdasarkan kategori ==========
  // Edit warna gradient di sini untuk setiap kategori
  List<Color> _getCategoryColors() {
    final gradients = {
      '1': [const Color(0xFFFF6B35), const Color(0xFFFFA726)], // Makanan - Orange gradient
      '2': [const Color(0xFF42A5F5), const Color(0xFF26C6DA)], // Minuman - Blue gradient
      '3': [const Color(0xFF7E57C2), const Color(0xFF5C6BC0)], // Elektronik - Purple gradient
    };
    final categoryId = widget.product.categoryId;
    // Kembalikan warna sesuai kategori, atau default orange jika tidak ditemukan
    return gradients[categoryId] ??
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
              colors[0].withValues(alpha: 0.05), // Warna pertama dengan transparansi
              const Color(0xFFFFF8F0), // Warna kedua
              Colors.white, // Warna ketiga
            ],
            stops: const [0.0, 0.3, 1.0], // Edit posisi warna (0.0-1.0)
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // ========== APPBAR - Header dengan tombol back ==========
              // Edit padding, warna, dan style di sini
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 20, 24, 16), // Edit padding (kiri, atas, kanan, bawah)
                child: Row(
                  children: [
                    // Tombol back - Edit style dan warna di sini
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white, // Edit warna background tombol
                        borderRadius: BorderRadius.circular(12), // Edit border radius
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha: 0.05), // Edit warna shadow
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
                        onPressed: () => Navigator.pop(context), // Aksi saat tombol diklik
                      ),
                    ),
                    const Spacer(), // Spacer untuk mendorong tombol ke kiri
                  ],
                ),
              ),

              // ========== PRODUCT CONTENT - Konten utama (icon, info, dan tombol) ==========
              Expanded(
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(), // Edit efek scroll
                  child: Column(
                    children: [
                      // ========== HERO ICON - Icon produk besar dengan animasi ==========
                      // Edit ukuran, warna, dan shadow di sini
                      ScaleTransition(
                        scale: _scaleAnimation, // Terapkan animasi scale
                        child: FadeTransition(
                          opacity: _fadeAnimation, // Terapkan animasi fade
                          child: Container(
                            width: 180, // Edit lebar icon container
                            height: 180, // Edit tinggi icon container
                            decoration: BoxDecoration(
                              shape: BoxShape.circle, // Edit shape (circle atau BoxShape.rectangle)
                              gradient: LinearGradient(
                                begin: Alignment.topLeft, // Edit arah gradient
                                end: Alignment.bottomRight, // Edit arah gradient
                                colors: colors, // Warna gradient kategori
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: colors[0].withValues(alpha: 0.3), // Edit warna shadow
                                  blurRadius: 30, // Edit blur shadow
                                  spreadRadius: 5, // Edit spread shadow
                                ),
                              ],
                            ),
                            child: Icon(
                              widget.product.icon, // Icon produk
                              size: 90, // Edit ukuran icon
                              color: Colors.white, // Edit warna icon
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 32), // Edit jarak antara icon dan card

                      // ========== PRODUCT INFO CARD - Card informasi produk ==========
                      // Edit padding, margin, dan style di sini
                      SlideTransition(
                        position: _slideAnimation, // Terapkan animasi slide
                        child: FadeTransition(
                          opacity: _fadeAnimation, // Terapkan animasi fade
                          child: Container(
                            width: double.infinity,
                            margin: const EdgeInsets.symmetric(horizontal: 24), // Edit margin horizontal
                            padding: const EdgeInsets.all(32), // Edit padding card
                            decoration: BoxDecoration(
                              color: Colors.white, // Edit warna background card
                              borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(40), // Edit border radius kiri atas
                                topRight: Radius.circular(40), // Edit border radius kanan atas
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05), // Edit warna shadow
                                  blurRadius: 30, // Edit blur shadow
                                  offset: const Offset(0, -10), // Edit posisi shadow (negatif = ke atas)
                                ),
                              ],
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // ========== PRODUCT NAME - Nama produk ==========
                                // Edit style teks di sini
                                Text(
                                  widget.product.name, // Nama produk
                                  style: const TextStyle(
                                    fontSize: 28, // Edit ukuran font
                                    fontWeight: FontWeight.bold, // Edit ketebalan font
                                    color: Color(0xFF2D3436), // Edit warna teks
                                    letterSpacing: -0.5, // Edit jarak antar huruf
                                    height: 1.2, // Edit tinggi baris
                                  ),
                                ),
                                const SizedBox(height: 16), // Edit jarak antara nama dan harga
                                // ========== PRICE - Harga produk dengan background gradient ==========
                                // Edit style, padding, dan shadow di sini
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 20, // Edit padding horizontal
                                    vertical: 12, // Edit padding vertical
                                  ),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: colors), // Gradient warna kategori
                                    borderRadius: BorderRadius.circular(16), // Edit border radius
                                    boxShadow: [
                                      BoxShadow(
                                        color: colors[0].withValues(alpha: 0.3), // Edit warna shadow
                                        blurRadius: 15, // Edit blur shadow
                                        offset: const Offset(0, 5), // Edit posisi shadow
                                      ),
                                    ],
                                  ),
                                  child: Text(
                                    _formatPrice(widget.product.price), // Harga yang sudah diformat
                                    style: const TextStyle(
                                      fontSize: 24, // Edit ukuran font
                                      fontWeight: FontWeight.bold, // Edit ketebalan font
                                      color: Colors.white, // Edit warna teks
                                      letterSpacing: -0.5, // Edit jarak antar huruf
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 32), // Edit jarak antara harga dan divider
                                // ========== DIVIDER - Garis pemisah ==========
                                // Edit tinggi dan warna divider di sini
                                Container(
                                  height: 1, // Edit tinggi divider
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      colors: [
                                        Colors.transparent, // Warna awal (transparan)
                                        Colors.grey[300]!, // Warna tengah
                                        Colors.transparent, // Warna akhir (transparan)
                                      ],
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 32), // Edit jarak antara divider dan deskripsi
                                // ========== DESCRIPTION SECTION - Bagian deskripsi produk ==========
                                // Edit style teks judul dan isi deskripsi di sini
                                const Text(
                                  'Deskripsi Produk', // Judul deskripsi
                                  style: TextStyle(
                                    fontSize: 18, // Edit ukuran font
                                    fontWeight: FontWeight.bold, // Edit ketebalan font
                                    color: Color(0xFF2D3436), // Edit warna teks
                                  ),
                                ),
                                const SizedBox(height: 12), // Edit jarak antara judul dan isi
                                Text(
                                  widget.product.description, // Menggunakan deskripsi dari model produk
                                  style: TextStyle(
                                    fontSize: 15, // Edit ukuran font
                                    color: Colors.grey[600], // Edit warna teks
                                    height: 1.6, // Edit tinggi baris
                                  ),
                                ),
                                const SizedBox(height: 40), // Edit jarak antara deskripsi dan tombol
                                // ========== ACTION BUTTON - Tombol beli sekarang ==========
                                // Edit style, ukuran, dan aksi tombol di sini
                                Container(
                                  width: double.infinity, // Lebar penuh
                                  height: 56, // Edit tinggi tombol
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: colors), // Gradient warna kategori
                                    borderRadius: BorderRadius.circular(16), // Edit border radius
                                    boxShadow: [
                                      BoxShadow(
                                        color: colors[0].withValues(alpha: 0.4), // Edit warna shadow
                                        blurRadius: 20, // Edit blur shadow
                                        offset: const Offset(0, 10), // Edit posisi shadow
                                      ),
                                    ],
                                  ),
                                  child: Material(
                                    color: Colors.transparent,
                                    child: InkWell(
                                      onTap: () {
                                        // Edit aksi saat tombol diklik di sini
                                        ScaffoldMessenger.of(
                                          context,
                                        ).showSnackBar(
                                          SnackBar(
                                            content: const Row(
                                              children: [
                                                Icon(
                                                  Icons.check_circle, // Edit icon snackbar
                                                  color: Colors.white, // Edit warna icon
                                                ),
                                                SizedBox(width: 12), // Edit jarak
                                                Text(
                                                  'Produk berhasil dibeli', // Edit teks snackbar
                                                  style: TextStyle(
                                                    fontWeight: FontWeight.w600, // Edit ketebalan font
                                                  ),
                                                ),
                                              ],
                                            ),
                                            backgroundColor: Color(0xFF2D3436), // Edit warna background snackbar
                                            behavior: SnackBarBehavior.floating, // Edit behavior snackbar
                                            shape: RoundedRectangleBorder(
                                              borderRadius:
                                                  BorderRadius.circular(12), // Edit border radius snackbar
                                            ),
                                          ),
                                        );
                                      },
                                      borderRadius: BorderRadius.circular(16), // Edit border radius ripple effect
                                      child: const Center(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.shopping_cart, // Edit icon tombol
                                              color: Colors.white, // Edit warna icon
                                              size: 22, // Edit ukuran icon
                                            ),
                                            SizedBox(width: 12), // Edit jarak antara icon dan teks
                                            Text(
                                              'Beli Sekarang', // Edit teks tombol
                                              style: TextStyle(
                                                fontSize: 16, // Edit ukuran font
                                                fontWeight: FontWeight.bold, // Edit ketebalan font
                                                color: Colors.white, // Edit warna teks
                                                letterSpacing: 0.5, // Edit jarak antar huruf
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20), // Edit jarak bawah card
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
