import 'dart:math';
import '../models/material_item.dart';
import 'storage_service.dart';

class CatalogService {
  final StorageService storage;
  final String _key = 'ecopoints_catalog_v1';
  CatalogService(this.storage);

  List<MaterialItem> load() {
    final raw = storage.read<List>(_key) ?? [];
    if (raw.isEmpty) {
      final seed = _seed();
      save(seed);
      return seed;
    }
    return raw
        .map((e) => MaterialItem.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  void save(List<MaterialItem> items) {
    storage.write(_key, items.map((e) => e.toMap()).toList());
  }

  String _id() => 'm_${Random().nextInt(1 << 31)}';

  List<MaterialItem> _seed() => [
    MaterialItem(
      id: _id(),
      name: 'Plástico',
      unit: 'kg',
      pointsPerUnit: 10,
      colorHex: '#1E88E5',
    ),
    MaterialItem(
      id: _id(),
      name: 'Vidrio',
      unit: 'kg',
      pointsPerUnit: 8,
      colorHex: '#43A047',
    ),
    MaterialItem(
      id: _id(),
      name: 'Papel',
      unit: 'kg',
      pointsPerUnit: 6,
      colorHex: '#FB8C00',
    ),
    MaterialItem(
      id: _id(),
      name: 'Orgánicos',
      unit: 'kg',
      pointsPerUnit: 4,
      colorHex: '#8D6E63',
    ),
    MaterialItem(
      id: _id(),
      name: 'Metales',
      unit: 'kg',
      pointsPerUnit: 12,
      colorHex: '#6D4C41',
    ),
  ];
}
