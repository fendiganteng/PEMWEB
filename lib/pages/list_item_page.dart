
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/item_controller.dart';
import '../routes/app_routes.dart';

class ListItemPage extends GetView<ItemController> {
  const ListItemPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('List Item'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Obx(
            () => ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: controller.items.length,
          itemBuilder: (context, index) {
            final item = controller.items[index];

            return Card(
              margin: const EdgeInsets.only(bottom: 14),
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: CircleAvatar(
                  radius: 28,
                  backgroundColor: Colors.indigo,
                  child: Icon(
                    item.icon,
                    color: Colors.white,
                  ),
                ),
                title: Text(
                  item.name,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: const Text('Ketuk untuk melihat detail'),
                trailing: const Icon(Icons.chevron_right),

                // Mengirim data melalui arguments.
                onTap: () {
                  Get.toNamed(
                    AppRoutes.detailItem,
                    arguments: {
                      'name': item.name,
                      'description': item.description,
                      'icon': item.icon,
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
