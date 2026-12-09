
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import '../widgets/counter_view.dart';

class CounterObxPage extends StatelessWidget {
  const CounterObxPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.find<CounterController>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter Obx'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),

      // Obx mengamati perubahan reactive variable.
      // UI diperbarui otomatis tanpa update().
      body: Obx(
            () => CounterView(
          title: 'Reactive Counter',
          description: 'State Management menggunakan Obx',
          value: controller.count.value,
          onIncrement: controller.increment,
          onDecrement: controller.decrement,
          onReset: () => controller.reset(),
          color: Colors.indigo,
        ),
      ),
    );
  }
}
