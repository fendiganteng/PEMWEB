
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import 'routes/app_pages.dart';
import 'routes/app_routes.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Inisialisasi penyimpanan lokal.
  await GetStorage.init();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final storage = GetStorage();

    // Membaca tema yang sebelumnya disimpan.
    final bool isDarkMode =
        storage.read<bool>('darkMode') ?? false;

    return GetMaterialApp(
      title: 'Katalog GetX',
      debugShowCheckedModeBanner: false,

      // Tema terang.
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        colorSchemeSeed: Colors.indigo,
      ),

      // Tema gelap.
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Colors.indigo,
      ),

      // Menggunakan tema dari penyimpanan lokal.
      themeMode: isDarkMode
          ? ThemeMode.dark
          : ThemeMode.light,

      // Route awal aplikasi.
      initialRoute: AppRoutes.home,

      // Mendaftarkan semua named route.
      getPages: AppPages.pages,
    );
  }
}
