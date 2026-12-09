
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class SettingsController extends GetxController {
  final storage = GetStorage();

  final isDarkMode = false.obs;

  @override
  void onInit() {
    super.onInit();

    // Membaca preferensi yang sudah tersimpan.
    isDarkMode.value =
        storage.read<bool>('darkMode') ?? false;
  }

  Future<void> changeTheme(bool value) async {
    isDarkMode.value = value;

    // Mengubah tema seluruh aplikasi.
    Get.changeThemeMode(
      value ? ThemeMode.dark : ThemeMode.light,
    );

    // Menyimpan preferensi ke penyimpanan lokal.
    await storage.write('darkMode', value);
  }
}
