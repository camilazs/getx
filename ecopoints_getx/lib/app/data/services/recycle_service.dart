import 'dart:math';
import '../models/recycle_entry.dart';
import '../models/material_item.dart';
import 'storage_service.dart';

class RecycleService {
  final StorageService storage;
  final String _key = 'ecopoints_entries_v1';
  RecycleService(this.storage);

  List<RecycleEntry> load() {
    final raw = storage.read<List>(_key) ?? [];
    return raw
        .map((e) => RecycleEntry.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  void save(List<RecycleEntry> entries) {
    storage.write(_key, entries.map((e) => e.toMap()).toList());
  }

  int calcPoints(MaterialItem mat, double amount) {
    final pts = (mat.pointsPerUnit * amount).round();
    return pts < 0 ? 0 : pts;
  }

  String newId() => 'e_${Random().nextInt(1 << 31)}';

  String todayIso() {
    final now = DateTime.now();
    return '${now.year}-${now.month}-${now.day}';
  }
}
