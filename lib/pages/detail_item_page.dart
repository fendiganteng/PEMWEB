
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DetailItemPage extends StatelessWidget {
  const DetailItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Menerima data dari halaman List Item.
    final args = Get.arguments;

    final data = args is Map<String, dynamic>
        ? args
        : <String, dynamic>{};

    final String name =
        data['name'] as String? ?? 'Item tidak ditemukan';

    final String description =
        data['description'] as String? ??
            'Silakan pilih produk dari halaman List Item.';

    final IconData icon =
        data['icon'] as IconData? ?? Icons.inventory_2;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Item'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              height: 230,
              decoration: BoxDecoration(
                color: Colors.indigo.withAlpha(30),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Icon(
                icon,
                size: 110,
                color: Colors.indigo,
              ),
            ),
            const SizedBox(height: 30),
            Text(
              name,
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Deskripsi Produk',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              description,
              style: const TextStyle(
                fontSize: 16,
                height: 1.6,
              ),
            ),
            const SizedBox(height: 35),
            ElevatedButton.icon(
              onPressed: () {
                Get.back();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.indigo,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.all(18),
              ),
              icon: const Icon(Icons.arrow_back),
              label: const Text('Kembali'),
            ),
          ],
        ),
      ),
    );
  }
}
