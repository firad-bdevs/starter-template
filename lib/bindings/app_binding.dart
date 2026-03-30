import 'package:get/get.dart';
import '../core/storage/storage_service.dart';
import '../core/network/network_caller.dart';
import '../features/home/service/home_service.dart';
import '../features/home/controller/home_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // Core Services
    Get.put<StorageService>(StorageService(), permanent: true);
    Get.put<NetworkCaller>(NetworkCaller(), permanent: true);

    // Home Feature
    Get.lazyPut(() => HomeService(), fenix: true);
    Get.lazyPut(
      () => HomeController(homeService: Get.find<HomeService>()),
      fenix: true,
    );
  }
}
