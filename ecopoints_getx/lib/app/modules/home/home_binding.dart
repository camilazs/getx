import 'package:get/get.dart';
import '../../data/services/storage_service.dart';
import '../../data/services/catalog_service.dart';
import '../../data/services/recycle_service.dart';
import '../../data/services/gamification_service.dart';
import 'home_controller.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Servicios base
    Get.put(StorageService());
    Get.put(CatalogService(Get.find<StorageService>()));
    Get.put(RecycleService(Get.find<StorageService>()));
    Get.put(GamificationService());
    // Controller
    Get.put(HomeController());
  }
}
