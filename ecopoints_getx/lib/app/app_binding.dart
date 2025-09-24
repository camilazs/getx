import 'package:get/get.dart';

import 'data/services/storage_service.dart';
import 'data/services/catalog_service.dart';
import 'data/services/recycle_service.dart';
import 'data/services/gamification_service.dart';
import 'data/services/quiz_service.dart';

import 'modules/home/home_controller.dart';
import 'modules/catalog/catalog_controller.dart';
import 'modules/entries/entries_controller.dart';
import 'modules/quiz/quiz_controller.dart';
import 'modules/progress/progress_controller.dart';
import 'modules/settings/settings_controller.dart';

class AppBinding extends Bindings {
  @override
  void dependencies() {
    // --- Servicios base (una sola instancia para toda la app)
    Get.put(StorageService(), permanent: true);
    Get.put(CatalogService(Get.find<StorageService>()), permanent: true);
    Get.put(RecycleService(Get.find<StorageService>()), permanent: true);
    Get.put(GamificationService(), permanent: true);
    Get.put(QuizService(Get.find<StorageService>()), permanent: true);

    // --- Controladores (lazy + fenix: se recrean si el sistema los elimina)
    Get.lazyPut<HomeController>(() => HomeController(), fenix: true);
    Get.lazyPut<CatalogController>(() => CatalogController(), fenix: true);
    Get.lazyPut<EntriesController>(() => EntriesController(), fenix: true);
    Get.lazyPut<QuizController>(() => QuizController(), fenix: true);
    Get.lazyPut<ProgressController>(() => ProgressController(), fenix: true);
    Get.lazyPut<SettingsController>(() => SettingsController(), fenix: true);

    // Tema (para Settings) – también lazy
    Get.lazyPut<ThemeController>(() => ThemeController(), fenix: true);
  }
}
