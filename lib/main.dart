import 'package:flutter/material.dart';

void main() {
  runApp(
    //membungkus aplikasi dengan change notifier agar state bisa diakses oleh widget lain
    ChangeNotifierProvider(
      create: (context) => CartModel(),
      child: const MyApp(),
    ),
  );
}

class CartModel extends ChangeNotifier {
  // List untuk menyimpan item yang ada di keranjang
  final List<String> _items = [];

  // Getter untuk mendapatkan daftar item di keranjang
  List<String> get items => _items;

  // Method untuk menambahkan item ke keranjang
  void addItem(String itemName) {
    _items.add(itemName);
    notifyListeners(); // Memberitahu widget yang mendengarkan bahwa ada perubahan
  }

  // Method untuk menghapus item dari keranjang
  void removeItem(String item) {
    _items.remove(item);
    notifyListeners(); // Memberitahu widget yang mendengarkan bahwa ada perubahan
  }
}