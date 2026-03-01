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