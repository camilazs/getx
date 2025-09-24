import 'package:get/get.dart';
import '../../data/models/material_item.dart';
import '../../data/models/recycle_entry.dart';
import '../../data/services/catalog_service.dart';
import '../../data/services/recycle_service.dart';
import '../../data/services/gamification_service.dart';

class HomeController extends GetxController {
  late final CatalogService catalogService;
  late final RecycleService recycleService;
  late final GamificationService gamification;

  final materials = <MaterialItem>[].obs;
  final entries = <RecycleEntry>[].obs;

  final totalPoints = 0.obs;
  final todayIso = ''.obs;
  final streak = 0.obs;
  final bestStreak = 0.obs;

  @override
  void onInit() {
    catalogService = Get.find<CatalogService>();
    recycleService = Get.find<RecycleService>();
    gamification = Get.find<GamificationService>();

    materials.value = catalogService.load();
    entries.value = recycleService.load();
    todayIso.value = recycleService.todayIso();

    _recalc();
    ever(entries, (_) {
      recycleService.save(entries);
      _recalc();
    });
    super.onInit();
  }

  void _recalc() {
    totalPoints.value = entries.fold(0, (p, e) => p + e.points);
    streak.value = gamification.streak;
    bestStreak.value = gamification.bestStreak;
  }
}
