
import 'package:get/get.dart';

import '../bindings/item_binding.dart';
import '../controllers/settings_controller.dart';

import '../pages/home_page.dart';
import '../pages/list_item_page.dart';
import '../pages/detail_item_page.dart';
import '../pages/settings_page.dart';

import 'app_routes.dart';

class AppPages {
  static final pages = <GetPage>[
    // Halaman Home.
    GetPage(
      name: AppRoutes.home,
      page: () => const HomePage(),
    ),

    // Halaman List Item dengan Binding.
    GetPage(
      name: AppRoutes.listItem,
      page: () => const ListItemPage(),
      binding: ItemBinding(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 400),
    ),

    // Halaman Detail Item.
    GetPage(
      name: AppRoutes.detailItem,
      page: () => const DetailItemPage(),
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 500),
    ),

    // Halaman Pengaturan.
    GetPage(
      name: AppRoutes.settings,
      page: () => const SettingsPage(),
      binding: BindingsBuilder(() {
        Get.lazyPut<SettingsController>(
              () => SettingsController(),
        );
      }),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 400),
    ),
  ];
}
