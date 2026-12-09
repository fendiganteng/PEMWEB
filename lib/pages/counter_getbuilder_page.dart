
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/counter_controller.dart';
import '../widgets/counter_view.dart';

class CounterGetBuilderPage extends StatelessWidget {
  const CounterGetBuilderPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Counter GetBuilder'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),

      // GetBuilder menggunakan variable biasa.
      // UI diperbarui ketika controller memanggil update().
      // Berbeda dengan Obx yang bersifat reactive.
      body: GetBuilder<CounterController>(
        builder: (controller) {
          return CounterView(
            title: 'Manual Counter',
            description: 'State Management menggunakan GetBuilder',
            value: controller.manualCount,
            onIncrement: controller.incrementManual,
            onDecrement: controller.decrementManual,
            onReset: () => controller.reset(manual: true),
            color: Colors.teal,
          );
        },
      ),
    );
  }
}
