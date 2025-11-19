import 'package:flutter/material.dart';
import '../models/category.dart';
import '../models/product.dart';

// ========== DATA KATEGORI - Edit, tambah, atau hapus kategori di sini ==========
final List<Category> categories = [
  // ========== KATEGORI 1 - Edit data kategori pertama ==========
  Category(
    id: '1', // Edit ID kategori (harus unik, contoh: '1', '2', '3')
    name: 'Makanan', // Edit nama kategori (contoh: 'Makanan', 'Minuman')
    icon: Icons
        .restaurant, // Edit icon kategori (contoh: Icons.restaurant, Icons.local_drink)
  ),
  // ========== KATEGORI 2 - Edit data kategori kedua ==========
  Category(
    id: '2', // Edit ID kategori (harus unik)
    name: 'Minuman', // Edit nama kategori
    icon: Icons.local_drink, // Edit icon kategori
  ),
  // ========== KATEGORI 3 - Edit data kategori ketiga ==========
  Category(
    id: '3', // Edit ID kategori (harus unik)
    name: 'Elektronik', // Edit nama kategori
    icon: Icons.devices, // Edit icon kategori
  ),
  // ========== TAMBAH KATEGORI BARU - Copy template di bawah ini ==========
  // Category(
  //   id: '4',
  //   name: 'Nama Kategori',
  //   icon: Icons.icon_name,
  // ),
];

// ========== DATA PRODUK - Edit, tambah, atau hapus produk di sini ==========
final List<Product> products = [
  // ========== PRODUK MAKANAN - Produk dengan categoryId: '1' ==========
  Product(
    id: '1', // Edit ID produk (harus unik, contoh: '1', '2', '3')
    name: 'Nasi Goreng', // Edit nama produk
    price: 15000, // Edit harga produk (tanpa titik, contoh: 15000, 5000)
    categoryId:
        '1', // Edit ID kategori (harus sesuai dengan Category.id di atas)
    icon: Icons.rice_bowl, // Edit icon produk
    description:
        'Nasi goreng spesial dengan bumbu rempah pilihan, telur, dan ayam. Dihidangkan dengan kerupuk dan acar segar. Cocok untuk sarapan atau makan siang.',
  ),
  Product(
    id: '2', // Edit ID produk
    name: 'Mie Ayam', // Edit nama produk
    price: 12000, // Edit harga produk
    categoryId: '1', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.lunch_dining, // Edit icon produk
    description:
        'Mie ayam dengan kuah kaldu ayam yang gurih, dilengkapi dengan ayam suwir, pangsit goreng, dan sayuran segar. Rasa autentik yang menggugah selera.',
  ),
  Product(
    id: '3', // Edit ID produk
    name: 'Gado-gado', // Edit nama produk
    price: 10000, // Edit harga produk
    categoryId: '1', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.food_bank, // Edit icon produk
    description:
        'Salad khas Indonesia dengan sayuran segar, tahu, tempe, dan telur rebus. Disajikan dengan bumbu kacang yang kental dan lezat. Makanan sehat dan bergizi.',
  ),
  Product(
    id: '4', // Edit ID produk
    name: 'Sate Ayam', // Edit nama produk
    price: 20000, // Edit harga produk
    categoryId: '1', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.kebab_dining, // Edit icon produk
    description:
        'Sate ayam dengan bumbu kacang yang khas. Daging ayam yang empuk dan dibumbui dengan rempah-rempah pilihan. Disajikan dengan lontong dan sambal.',
  ),
  // ========== PRODUK MINUMAN - Produk dengan categoryId: '2' ==========
  Product(
    id: '5', // Edit ID produk
    name: 'Es Teh Manis', // Edit nama produk
    price: 5000, // Edit harga produk
    categoryId: '2', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.emoji_food_beverage, // Edit icon produk
    description:
        'Es teh manis yang menyegarkan dengan gula pasir pilihan. Minuman klasik yang cocok menemani setiap hidangan. Dingin dan nikmat di segala cuaca.',
  ),
  Product(
    id: '6', // Edit ID produk
    name: 'Jus Jeruk', // Edit nama produk
    price: 8000, // Edit harga produk
    categoryId: '2', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.local_drink, // Edit icon produk
    description:
        'Jus jeruk segar yang diperas langsung dari buah jeruk pilihan. Kaya akan vitamin C dan rasa yang menyegarkan. Tanpa tambahan gula berlebihan.',
  ),
  Product(
    id: '7', // Edit ID produk
    name: 'Kopi Hitam', // Edit nama produk
    price: 6000, // Edit harga produk
    categoryId: '2', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.coffee, // Edit icon produk
    description:
        'Kopi hitam murni dari biji kopi pilihan. Aroma yang harum dan rasa yang kuat. Cocok untuk menemani aktivitas pagi atau sore hari.',
  ),
  Product(
    id: '8', // Edit ID produk
    name: 'Es Campur', // Edit nama produk
    price: 10000, // Edit harga produk
    categoryId: '2', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.icecream, // Edit icon produk
    description:
        'Es campur dengan berbagai isian seperti nata de coco, kelapa muda, kolang-kaling, dan sirup merah. Minuman manis dan menyegarkan yang sempurna.',
  ),
  // ========== PRODUK ELEKTRONIK - Produk dengan categoryId: '3' ==========
  Product(
    id: '9', // Edit ID produk
    name: 'Smartphone', // Edit nama produk
    price: 3000000, // Edit harga produk
    categoryId: '3', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.smartphone, // Edit icon produk
    description:
        'Smartphone dengan performa tinggi, kamera berkualitas, dan baterai tahan lama. Layar AMOLED yang jernih dan desain modern yang elegan. Dilengkapi dengan fitur-fitur canggih terbaru.',
  ),
  Product(
    id: '10', // Edit ID produk
    name: 'Laptop', // Edit nama produk
    price: 8000000, // Edit harga produk
    categoryId: '3', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.laptop, // Edit icon produk
    description:
        'Laptop dengan prosesor terbaru, RAM besar, dan SSD cepat. Cocok untuk produktivitas, gaming, dan kreativitas. Layar Full HD yang tajam dan keyboard yang nyaman digunakan.',
  ),
  Product(
    id: '11', // Edit ID produk
    name: 'Headphone', // Edit nama produk
    price: 500000, // Edit harga produk
    categoryId: '3', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.headphones, // Edit icon produk
    description:
        'Headphone dengan kualitas suara Hi-Fi, noise cancellation aktif, dan desain ergonomis. Baterai tahan lama hingga 30 jam. Cocok untuk mendengarkan musik, gaming, atau bekerja.',
  ),
  Product(
    id: '12', // Edit ID produk
    name: 'Mouse', // Edit nama produk
    price: 200000, // Edit harga produk
    categoryId: '3', // Edit ID kategori (harus sesuai dengan Category.id)
    icon: Icons.mouse, // Edit icon produk
    description:
        'Mouse ergonomis dengan sensor presisi tinggi, DPI yang dapat disesuaikan, dan desain yang nyaman digenggam. Cocok untuk gaming dan produktivitas sehari-hari.',
  ),
  // ========== TAMBAH PRODUK BARU - Copy template di bawah ini ==========
  // Product(
  //   id: '13',
  //   name: 'Nama Produk',
  //   price: 10000,
  //   categoryId: '1', // Harus sesuai dengan Category.id
  //   icon: Icons.icon_name,
  //   description: 'Deskripsi produk yang menjelaskan detail dan keunggulan produk.',
  // ),
];

// ========== FUNGSI HELPER - Mendapatkan produk berdasarkan kategori ==========
// Jangan ubah fungsi ini kecuali Anda tahu apa yang Anda lakukan
List<Product> getProductsByCategory(String categoryId) {
  // Mengembalikan list produk yang memiliki categoryId sesuai parameter
  return products.where((product) => product.categoryId == categoryId).toList();
}

// ========== FUNGSI HELPER - Mendapatkan kategori berdasarkan ID ==========
// Jangan ubah fungsi ini kecuali Anda tahu apa yang Anda lakukan
Category? getCategoryById(String categoryId) {
  // Mencari kategori dengan ID yang sesuai, mengembalikan null jika tidak ditemukan
  try {
    return categories.firstWhere((category) => category.id == categoryId);
  } catch (e) {
    return null; // Mengembalikan null jika kategori tidak ditemukan
  }
}

// ========== FUNGSI HELPER - Validasi konsistensi data produk dan kategori ==========
// Memastikan semua produk memiliki kategori yang valid
bool validateDataConsistency() {
  for (var product in products) {
    final category = getCategoryById(product.categoryId);
    if (category == null) {
      return false; // Produk memiliki categoryId yang tidak ada di categories
    }
  }
  return true; // Semua produk memiliki kategori yang valid
}
