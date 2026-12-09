
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CounterController extends GetxController {
  // Reactive variable untuk Obx.
  final count = 0.obs;

  // Variable biasa untuk GetBuilder.
  int manualCount = 0;

  // =========================
  // VERSI OBX
  // =========================

  void increment() {
    count.value++;
    checkMultiple(count.value);
  }

  void decrement() {
    count.value--;
    checkMultiple(count.value);
  }

  // Obx memperbarui UI secara otomatis
  // ketika nilai reactive variable berubah.

  // =========================
  // VERSI GETBUILDER
  // =========================

  void incrementManual() {
    manualCount++;
    update();
    checkMultiple(manualCount);
  }

  void decrementManual() {
    manualCount--;
    update();
    checkMultiple(manualCount);
  }

  // GetBuilder membutuhkan update()
  // untuk memperbarui tampilan UI.

  // =========================
  // SNACKBAR
  // =========================

  void checkMultiple(int value) {
    if (value > 0 && value % 10 == 0) {
      Get.snackbar(
        'Selamat!',
        'Kamu mencapai angka $value!',
        snackPosition: SnackPosition.TOP,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        icon: const Icon(
          Icons.emoji_events,
          color: Colors.white,
        ),
        duration: const Duration(seconds: 3),
        margin: const EdgeInsets.all(12),
      );
    }
  }

  // =========================
  // DIALOG KONFIRMASI RESET
  // =========================

  Future<void> reset({bool manual = false}) async {
    if (Get.isSnackbarOpen) {
      await Get.closeCurrentSnackbar();
    }

    final confirmed = await Get.defaultDialog<bool>(
      title: 'Konfirmasi Reset',
      middleText: 'Yakin reset?',
      barrierDismissible: false,
      confirm: ElevatedButton(
        onPressed: () => Get.back(result: true),
        child: const Text('Ya, Reset'),
      ),
      cancel: OutlinedButton(
        onPressed: () => Get.back(result: false),
        child: const Text('Batal'),
      ),
    );

    if (confirmed == true) {
      if (manual) {
        manualCount = 0;
        update();
      } else {
        count.value = 0;
      }
    }
  }
}
