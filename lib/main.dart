
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import 'controllers/counter_controller.dart';
import 'pages/counter_obx_page.dart';
import 'pages/counter_getbuilder_page.dart';

void main() {
  Get.put(CounterController(), permanent: true);
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Counter GetX',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.indigo,
      ),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Praktikum 9 - GetX'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Icon(
                Icons.layers_outlined,
                size: 85,
                color: Colors.indigo,
              ),
              const SizedBox(height: 20),
              const Text(
                'COUNTER GETX',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                'Perbandingan Obx dan GetBuilder',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.indigo,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(18),
                ),
                onPressed: () {
                  Get.to(() => const CounterObxPage());
                },
                icon: const Icon(Icons.bolt),
                label: const Text('Counter Obx'),
              ),
              const SizedBox(height: 16),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.teal,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(18),
                ),
                onPressed: () {
                  Get.to(() => const CounterGetBuilderPage());
                },
                icon: const Icon(Icons.sync),
                label: const Text('Counter GetBuilder'),
              ),
              const SizedBox(height: 40),
              const Text(
                'M. Mauludiy Efendi\n4123015\nSistem Informasi',
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
