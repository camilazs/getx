import 'package:get/get.dart';
import '../../data/models/material_item.dart';
import '../../data/services/catalog_service.dart';

class CatalogController extends GetxController {
  late final CatalogService service;
  final items = <MaterialItem>[].obs;

  @override
  void onInit() {
    service = Get.find<CatalogService>();
    items.value = service.load();
    ever(items, (_) => service.save(items));
    super.onInit();
  }

  void addItem(String name, String unit, int points, String colorHex) {
    items.add(
      MaterialItem(
        id: 'mat_${items.length + 1}',
        name: name,
        unit: unit,
        pointsPerUnit: points,
        colorHex: colorHex,
      ),
    );
  }

  void deleteItem(MaterialItem m) => items.remove(m);
}
