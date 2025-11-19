import 'package:flutter/material.dart';

// ========== MODEL PRODUCT - Struktur data produk ==========
class Product {
  // ========== PROPERTI PRODUCT - Edit field data produk ==========
  final String id; // ID unik produk (contoh: '1', '2', '3')
  final String name; // Nama produk (contoh: 'Nasi Goreng', 'Es Teh Manis')
  final double price; // Harga produk (contoh: 15000.0, 5000.0)
  final String categoryId; // ID kategori produk (harus sesuai dengan Category.id)
  final IconData icon; // Icon produk (contoh: Icons.rice_bowl, Icons.emoji_food_beverage)
  final String description; // Deskripsi produk

  // ========== KONSTRUKTOR - Membuat instance Product ==========
  const Product({
    required this.id, // Wajib diisi saat membuat Product
    required this.name, // Wajib diisi saat membuat Product
    required this.price, // Wajib diisi saat membuat Product
    required this.categoryId, // Wajib diisi saat membuat Product (harus sesuai dengan Category.id)
    required this.icon, // Wajib diisi saat membuat Product
    required this.description, // Wajib diisi saat membuat Product
  });

  // ========== EQUALITY - Membandingkan dua Product ==========
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product &&
        other.id == id &&
        other.name == name &&
        other.price == price &&
        other.categoryId == categoryId &&
        other.description == description;
  }

  // ========== HASH CODE - Untuk penggunaan di Set/Map ==========
  @override
  int get hashCode {
    return Object.hash(id, name, price, categoryId, description);
  }

  // ========== TO STRING - Representasi string dari Product ==========
  @override
  String toString() {
    return 'Product(id: $id, name: $name, price: $price, categoryId: $categoryId)';
  }
}

