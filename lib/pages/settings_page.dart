
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/settings_controller.dart';

class SettingsPage extends GetView<SettingsController> {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pengaturan'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Preferensi Aplikasi',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),

            // Obx memperbarui tampilan switch.
            Obx(
                  () => Card(
                child: SwitchListTile(
                  contentPadding: const EdgeInsets.all(12),
                  secondary: Icon(
                    controller.isDarkMode.value
                        ? Icons.dark_mode
                        : Icons.light_mode,
                    color: Colors.indigo,
                  ),
                  title: const Text('Mode Gelap'),
                  subtitle: Text(
                    controller.isDarkMode.value
                        ? 'Aktif'
                        : 'Tidak aktif',
                  ),
                  value: controller.isDarkMode.value,
                  onChanged: (value) {
                    controller.changeTheme(value);
                  },
                ),
              ),
            ),

            const SizedBox(height: 16),
            const Card(
              child: ListTile(
                leading: Icon(
                  Icons.save_outlined,
                  color: Colors.indigo,
                ),
                title: Text('Penyimpanan Lokal'),
                subtitle: Text(
                  'Preferensi tersimpan otomatis menggunakan GetStorage.',
                ),
              ),
            ),

            const SizedBox(height: 25),
            const Divider(),
            const ListTile(
              leading: Icon(Icons.info_outline),
              title: Text('Versi Aplikasi'),
              subtitle: Text('1.0.0'),
            ),
          ],
        ),
      ),
    );
  }
}
