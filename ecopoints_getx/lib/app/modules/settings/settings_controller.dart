import 'dart:convert';
import 'package:flutter/material.dart'; // <- para usar ThemeMode de Flutter
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

import '../../data/services/storage_service.dart';
import '../../data/services/recycle_service.dart';
import '../../data/services/catalog_service.dart';
import '../../data/models/recycle_entry.dart';
import '../../data/models/material_item.dart';

class ThemeController extends GetxController {
  final _box = GetStorage();
  final mode = ThemeMode.system.obs;

  @override
  void onInit() {
    final saved = _box.read('themeMode') ?? 'system';
    mode.value = _fromString(saved);
    super.onInit();
  }

  void toggle() {
    mode.value = (mode.value == ThemeMode.dark)
        ? ThemeMode.light
        : ThemeMode.dark;
    _box.write('themeMode', _toString(mode.value));
  }

  ThemeMode _fromString(String s) => {
    'light': ThemeMode.light,
    'dark': ThemeMode.dark,
    'system': ThemeMode.system,
  }[s]!;
  String _toString(ThemeMode m) => {
    ThemeMode.light: 'light',
    ThemeMode.dark: 'dark',
    ThemeMode.system: 'system',
  }[m]!;
}

class SettingsController extends GetxController {
  late final StorageService storage;
  late final RecycleService recycle;
  late final CatalogService catalog;

  @override
  void onInit() {
    storage = Get.find<StorageService>();
    recycle = Get.find<RecycleService>();
    catalog = Get.find<CatalogService>();

    if (!Get.isRegistered<ThemeController>()) {
      Get.put(ThemeController());
    }
    super.onInit();
  }

  /// Exporta TODO en un único JSON (entries + materials)
  String exportAll() {
    final entries = recycle.load().map((e) => e.toMap()).toList();
    final materials = catalog.load().map((m) => m.toMap()).toList();
    return jsonEncode({'entries': entries, 'materials': materials});
  }

  /// Importa desde un JSON pegado en texto
  bool importAll(String jsonStr) {
    try {
      final data = jsonDecode(jsonStr) as Map<String, dynamic>;

      final entries = (data['entries'] as List)
          .map((e) => RecycleEntry.fromMap(Map<String, dynamic>.from(e)))
          .toList();

      final materials = (data['materials'] as List)
          .map((m) => MaterialItem.fromMap(Map<String, dynamic>.from(m)))
          .toList();

      recycle.save(entries);
      catalog.save(materials);
      return true;
    } catch (_) {
      return false;
    }
  }
}
