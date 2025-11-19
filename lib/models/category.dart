import 'package:flutter/material.dart';

// ========== MODEL CATEGORY - Struktur data kategori ==========
class Category {
  // ========== PROPERTI CATEGORY - Edit field data kategori ==========
  final String id; // ID unik kategori (contoh: '1', '2', '3')
  final String name; // Nama kategori (contoh: 'Makanan', 'Minuman')
  final IconData icon; // Icon kategori (contoh: Icons.restaurant, Icons.local_drink)

  // ========== KONSTRUKTOR - Membuat instance Category ==========
  const Category({
    required this.id, // Wajib diisi saat membuat Category
    required this.name, // Wajib diisi saat membuat Category
    required this.icon, // Wajib diisi saat membuat Category
  });

  // ========== EQUALITY - Membandingkan dua Category ==========
  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Category &&
        other.id == id &&
        other.name == name;
  }

  // ========== HASH CODE - Untuk penggunaan di Set/Map ==========
  @override
  int get hashCode {
    return Object.hash(id, name);
  }

  // ========== TO STRING - Representasi string dari Category ==========
  @override
  String toString() {
    return 'Category(id: $id, name: $name)';
  }
}

