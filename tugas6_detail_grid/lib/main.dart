import 'package:flutter/material.dart';
import 'package:tugas6_detail_grid/homePage.dart';

void main() {
  runApp(const MyApp());
}

final List<Map<String, String>> dataWisata = [
  {
    'nama': 'Raja Ampat',
    'lokasi': 'Papua',
    'gambar': 'https://images.unsplash.com/photo-1703769605297-cc74106244d9?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
  },
  {
    'nama': 'Candi Borobudur',
    'lokasi': 'Magelang',
    'gambar': 'https://images.unsplash.com/photo-1689904575573-ac10f7edc6f9?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
  },
  {
    'nama': 'Gunung Bromo',
    'lokasi': 'Jawa Tengah',
    'gambar': 'https://plus.unsplash.com/premium_photo-1697729935951-420138024919?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
  },
  {
    'nama': 'Banda Neira',
    'lokasi': 'Maluku',
    'gambar': 'https://images.unsplash.com/photo-1703081350237-ef57fafb6f6a?w=500&auto=format&fit=crop&q=60&ixlib=rb-4.1.0&ixid=NHwxMjA3fDA%3D',
  },
];

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Katalog Wisata',
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}
