import 'package:get/get.dart';
import 'app_routes.dart';

import '../features/home/view/home_screen.dart';

class AppPages {
  static final routes = [
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
    ),
  ];
}
