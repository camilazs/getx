import 'package:get/get.dart';
import '../../data/models/recycle_entry.dart';
import '../../data/models/material_item.dart';
import '../../data/models/badge.dart';
import '../../data/services/catalog_service.dart';
import '../../data/services/recycle_service.dart';
import '../../data/services/gamification_service.dart';

class ProgressController extends GetxController {
  late final CatalogService catalogService;
  late final RecycleService recycleService;
  late final GamificationService gamification;

  final entries = <RecycleEntry>[].obs;
  final materials = <MaterialItem>[].obs;

  final totalPoints = 0.obs;
  final badges = <Badge>[].obs;

  @override
  void onInit() {
    catalogService = Get.find<CatalogService>();
    recycleService = Get.find<RecycleService>();
    gamification = Get.find<GamificationService>();

    entries.value = recycleService.load();
    materials.value = catalogService.load();

    _recalc();
    ever(entries, (_) => _recalc());
    super.onInit();
  }

  void _recalc() {
    totalPoints.value = entries.fold(0, (p, e) => p + e.points);
    badges.value = gamification.computeBadges(totalPoints: totalPoints.value);
  }

  Map<String, double> totalsByMaterial() {
    final map = <String, double>{};
    for (final e in entries) {
      map[e.materialId] = (map[e.materialId] ?? 0) + e.amount;
    }
    return map;
  }
}
