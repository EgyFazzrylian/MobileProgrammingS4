import 'package:flutter/material.dart';
import 'package:flutter_p3/ui/produk_form.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(title: 'Menampilkan hello world', home: Produkform());
  }
}
