import 'package:flutter/material.dart';
import 'package:latihan_mobile2026/pages/bangun_datar_page.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: BangunDatarPage()
    );
  }
}