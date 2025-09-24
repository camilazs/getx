import 'package:get/get.dart';
import '../../data/models/material_item.dart';
import '../../data/models/recycle_entry.dart';
import '../../data/services/catalog_service.dart';
import '../../data/services/recycle_service.dart';
import '../../data/services/gamification_service.dart';

class EntriesController extends GetxController {
  late final CatalogService catalogService;
  late final RecycleService recycleService;
  late final GamificationService gamification;

  final materials = <MaterialItem>[].obs;
  final entries = <RecycleEntry>[].obs;

  @override
  void onInit() {
    catalogService = Get.find<CatalogService>();
    recycleService = Get.find<RecycleService>();
    gamification = Get.find<GamificationService>();

    materials.value = catalogService.load();
    entries.value = recycleService.load();
    ever(entries, (_) => recycleService.save(entries));
    super.onInit();
  }

  void createEntry({
    required String materialId,
    required double amount,
    String? place,
    String? photoPath,
    String? dateIso, // opcional (default hoy)
  }) {
    final mat = materials.firstWhere((m) => m.id == materialId);
    final pts = recycleService.calcPoints(mat, amount);
    final entry = RecycleEntry(
      id: recycleService.newId(),
      materialId: materialId,
      amount: amount,
      dateIso: dateIso ?? recycleService.todayIso(),
      place: place,
      photoPath: photoPath,
      points: pts,
    );
    entries.add(entry);

    // streak y racha
    gamification.registerActivityForToday();
  }

  void deleteEntry(RecycleEntry e) => entries.remove(e);

  int get totalPoints => entries.fold(0, (p, e) => p + e.points);
}
