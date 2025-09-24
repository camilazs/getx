import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../app_routes.dart';
import '../../widgets/stat_tile.dart';
import 'home_controller.dart';

class HomeView extends GetView<HomeController> {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('EcoPoints'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Get.toNamed(AppRoutes.settings),
          ),
        ],
      ),
      body: Obx(() {
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Row(
                children: [
                  Expanded(
                    child: StatTile(
                      title: 'Puntos',
                      value: '${controller.totalPoints.value}',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatTile(
                      title: 'Racha',
                      value: '${controller.streak.value}',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: StatTile(
                      title: 'Mejor racha',
                      value: '${controller.bestStreak.value}',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 12,
                runSpacing: 12,
                children: [
                  _HomeButton(
                    icon: Icons.add,
                    label: 'Nueva entrada',
                    onTap: () => Get.toNamed(AppRoutes.newEntry),
                  ),
                  _HomeButton(
                    icon: Icons.list,
                    label: 'Entradas',
                    onTap: () => Get.toNamed(AppRoutes.entries),
                  ),
                  _HomeButton(
                    icon: Icons.category,
                    label: 'Catálogo',
                    onTap: () => Get.toNamed(AppRoutes.catalog),
                  ),
                  _HomeButton(
                    icon: Icons.quiz,
                    label: 'EcoQuiz',
                    onTap: () => Get.toNamed(AppRoutes.quiz),
                  ),
                  _HomeButton(
                    icon: Icons.bar_chart,
                    label: 'Progreso',
                    onTap: () => Get.toNamed(AppRoutes.progress),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Hoy: ${controller.todayIso.value}',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}

class _HomeButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  const _HomeButton({
    required this.icon,
    required this.label,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Ink(
        width: 160,
        height: 110,
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.surfaceVariant,
          borderRadius: BorderRadius.circular(14),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(icon, size: 34),
            const SizedBox(height: 8),
            Text(label),
          ],
        ),
      ),
    );
  }
}
