import 'package:flutter/material.dart';

class DetailHomepage extends StatelessWidget {
  const DetailHomepage({super.key, required this.wisata});

  final Map<String, String> wisata;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(wisata['nama']!),
        backgroundColor: Colors.amber,
        foregroundColor: Colors.black,
      ),
      body: ListView(
        children: [
          Image.network(
            wisata['gambar']!,
            height: 280,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  wisata['nama']!,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    const Icon(Icons.location_on, color: Colors.amber),
                    const SizedBox(width: 8),
                    Text(
                      wisata['lokasi']!,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
