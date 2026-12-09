
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../routes/app_routes.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Katalog GetX'),
        centerTitle: true,
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            onPressed: () {
              Get.toNamed(AppRoutes.settings);
            },
            icon: const Icon(Icons.settings),
          ),
        ],
      ),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.shopping_bag_outlined,
                size: 100,
                color: Colors.indigo,
              ),
              const SizedBox(height: 24),
              const Text(
                'KATALOG PRODUK',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 12),
              const Text(
                'Aplikasi Multi-Screen dengan Navigasi GetX',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 35),

              // Navigasi menuju List Item.
              ElevatedButton.icon(
                onPressed: () {
                  Get.toNamed(AppRoutes.listItem);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(18),
                ),
                icon: const Icon(Icons.list_alt),
                label: const Text('Lihat Daftar Produk'),
              ),

              const SizedBox(height: 16),

              // Navigasi menuju Pengaturan.
              OutlinedButton.icon(
                onPressed: () {
                  Get.toNamed(AppRoutes.settings);
                },
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.all(18),
                ),
                icon: const Icon(Icons.settings),
                label: const Text('Pengaturan'),
              ),

              const SizedBox(height: 40),
              const Text(
                'M. Mauludiy Efendi\n'
                    '4123015\n'
                    'Sistem Informasi\n'
                    'Praktikum 10',
                textAlign: TextAlign.center,
                style: TextStyle(
                  height: 1.7,
                  color: Colors.grey,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
