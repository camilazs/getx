import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'progress_controller.dart';

class ProgressView extends GetView<ProgressController> {
  const ProgressView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Progreso')),
      body: Obx(() {
        final totals = controller.totalsByMaterial();
        if (controller.entries.isEmpty) {
          return const Center(child: Text('Aún no hay progreso.'));
        }
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              ListTile(
                tileColor: Theme.of(context).colorScheme.surfaceVariant,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                title: const Text('Puntos acumulados'),
                trailing: Text(
                  '${controller.totalPoints.value}',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: Text('Totales por material'),
              ),
              const SizedBox(height: 8),
              Expanded(
                child: ListView.separated(
                  itemCount: totals.length,
                  separatorBuilder: (_, __) => const Divider(height: 1),
                  itemBuilder: (_, i) {
                    final key = totals.keys.elementAt(i);
                    final value = totals[key]!;
                    return ListTile(
                      title: Text(key),
                      subtitle: Text(
                        'Cantidad total: ${value.toStringAsFixed(2)}',
                      ),
                    );
                  },
                ),
              ),
              const SizedBox(height: 8),
              Align(alignment: Alignment.centerLeft, child: Text('Insignias')),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: controller.badges
                    .map(
                      (b) => Chip(
                        avatar: Icon(
                          b.unlocked ? Icons.emoji_events : Icons.lock,
                        ),
                        label: Text(b.title),
                      ),
                    )
                    .toList(),
              ),
            ],
          ),
        );
      }),
    );
  }
}
