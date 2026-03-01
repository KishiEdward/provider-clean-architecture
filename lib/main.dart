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

  List<String> get items => _items;

  void addItem(String itemName) {
    _items.add(itemName);
    notifyListeners();
  }

  void removeAllItems() {
    _items.clear();
    notifyListeners();
  }
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      routes: {
        '/': (context) => const MyCatalog(),
        '/cart': (context) => const MyCart(),
      },
    );
  }
}