import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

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

class MyCatalog extends StatelessWidget {
  const MyCatalog({super.key});

  @override
  Widget build(BuildContext context) {
    final products = ['Nasi goreng', 'Sate ayam', 'Kopi', 'Teh', 'Ayam goreng'];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog makanan'),
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () => Navigator.pushNamed(context, '/cart'),
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return ListTile(
            title: Text(products[index]),
            trailing: AddButton(item: products[index]),
          );
        },
      ),
    );
  }
}

class AddButton extends StatelessWidget {
  final String item;
  const AddButton({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final isInCart = context.select<CartModel, bool>(
      (cart) => cart.items.contains(item),
    );

    return TextButton(
      onPressed: isInCart
          ? null
          : () {
              context.read<CartModel>().addItem(item);
            },
      child: isInCart
          ? const Icon(Icons.check, color: Colors.green)
          : const Text('Tambah'),
    );
  }
}

class MyCart extends StatelessWidget {
  const MyCart({super.key});

  @override
  Widget build(BuildContext context) {
    var cart = context.watch<CartModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Keranjang Belanja')),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.items.length,
              itemBuilder: (context, index) => ListTile(
                leading: const Icon(Icons.fastfood),
                title: Text(cart.items[index]),
              ),
            ),
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.all(16),
            child: ElevatedButton(
              onPressed: () => cart
                  .removeAllItems(), // 2. Perbaikan syntax onPressed dan nama method
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text(
                'Hapus Semua',
                style: TextStyle(color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    ); // 4. Tambahan titik koma (;)
  }
}
