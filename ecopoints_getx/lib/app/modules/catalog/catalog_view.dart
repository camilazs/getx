import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'catalog_controller.dart';

class CatalogView extends GetView<CatalogController> {
  const CatalogView({super.key});

  @override
  Widget build(BuildContext context) {
    final name = TextEditingController();
    final points = TextEditingController();
    String unit = 'kg';
    final color = TextEditingController(text: '#1E88E5');

    return Scaffold(
      appBar: AppBar(title: const Text('Catálogo de Materiales')),
      body: Obx(
        () => ListView.separated(
          itemCount: controller.items.length,
          separatorBuilder: (_, __) => const Divider(height: 1),
          itemBuilder: (_, i) {
            final m = controller.items[i];
            return ListTile(
              leading: CircleAvatar(backgroundColor: _parseColor(m.colorHex)),
              title: Text('${m.name} • ${m.pointsPerUnit}/${m.unit}'),
              subtitle: Text(m.id),
              trailing: IconButton(
                icon: const Icon(Icons.delete),
                onPressed: () => controller.deleteItem(m),
              ),
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () async {
          final ok = await showDialog<bool>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Agregar material'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextField(
                    controller: name,
                    decoration: const InputDecoration(labelText: 'Nombre'),
                  ),
                  TextField(
                    controller: points,
                    decoration: const InputDecoration(
                      labelText: 'Puntos por unidad',
                    ),
                    keyboardType: TextInputType.number,
                  ),
                  DropdownButton<String>(
                    value: unit,
                    items: const [
                      DropdownMenuItem(value: 'kg', child: Text('kg')),
                      DropdownMenuItem(value: 'ud', child: Text('ud')),
                    ],
                    onChanged: (v) => unit = v!,
                  ),
                  TextField(
                    controller: color,
                    decoration: const InputDecoration(
                      labelText: 'Color hex (#RRGGBB)',
                    ),
                  ),
                ],
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx, false),
                  child: const Text('Cancelar'),
                ),
                ElevatedButton(
                  onPressed: () => Navigator.pop(ctx, true),
                  child: const Text('Agregar'),
                ),
              ],
            ),
          );
          if (ok == true &&
              name.text.trim().isNotEmpty &&
              int.tryParse(points.text) != null) {
            controller.addItem(
              name.text.trim(),
              unit,
              int.parse(points.text),
              color.text.trim(),
            );
            name.clear();
            points.clear();
          }
        },
      ),
    );
  }

  Color _parseColor(String hex) {
    try {
      final h = hex.replaceAll('#', '');
      return Color(int.parse('FF$h', radix: 16));
    } catch (_) {
      return Colors.grey;
    }
  }
}
