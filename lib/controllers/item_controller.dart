
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../models/item_model.dart';

class ItemController extends GetxController {
  final items = <ItemModel>[
    const ItemModel(
      name: 'Laptop',
      description:
      'Laptop untuk kebutuhan kuliah, bekerja, dan pemrograman.',
      icon: Icons.laptop_mac,
    ),
    const ItemModel(
      name: 'Smartphone',
      description:
      'Smartphone untuk komunikasi, fotografi, dan aktivitas sehari-hari.',
      icon: Icons.smartphone,
    ),
    const ItemModel(
      name: 'Headphone',
      description:
      'Headphone dengan kualitas suara yang jernih dan nyaman digunakan.',
      icon: Icons.headphones,
    ),
    const ItemModel(
      name: 'Smartwatch',
      description:
      'Jam tangan pintar untuk memantau aktivitas dan kebugaran.',
      icon: Icons.watch,
    ),
    const ItemModel(
      name: 'Keyboard',
      description:
      'Keyboard yang nyaman untuk mengetik, belajar, dan bekerja.',
      icon: Icons.keyboard,
    ),
  ].obs;
}
