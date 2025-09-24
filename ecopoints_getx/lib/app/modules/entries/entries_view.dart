import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_routes.dart';
import '../../data/models/material_item.dart';
import '../../data/models/recycle_entry.dart';
import 'entries_controller.dart';

class EntriesView extends GetView<EntriesController> {
  const EntriesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Entradas de Reciclaje'),
        actions: [
          IconButton(
            icon: const Icon(Icons.add),
            onPressed: () => Get.toNamed(AppRoutes.newEntry),
          ),
        ],
      ),
      body: Obx(() {
        final items = controller.entries;
        if (items.isEmpty) {
          return const Center(
            child: Text('No hay entradas. Agrega la primera.'),
          );
        }
        return ListView.separated(
          itemCount: items.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, i) {
            final e = items[i];
            final m = controller.materials.firstWhereOrNull(
              (x) => x.id == e.materialId,
            );
            return ListTile(
              leading: CircleAvatar(
                child: Text(m?.name.characters.first ?? '?'),
              ),
              title: Text(
                '${m?.name ?? e.materialId} — ${e.amount} ${m?.unit ?? ''}',
              ),
              subtitle: Text('Fecha: ${e.dateIso} • Puntos: ${e.points}'),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => controller.deleteEntry(e),
              ),
            );
          },
        );
      }),
      bottomNavigationBar: Obx(
        () => Padding(
          padding: const EdgeInsets.all(12),
          child: Text(
            'Puntos totales: ${controller.totalPoints}',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
