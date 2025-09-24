import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'entries_controller.dart';

class NewEntryView extends GetView<EntriesController> {
  const NewEntryView({super.key});

  @override
  Widget build(BuildContext context) {
    String? materialId = controller.materials.isNotEmpty
        ? controller.materials.first.id
        : null;
    final amountCtrl = TextEditingController();
    final placeCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Nueva entrada')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButtonFormField<String>(
              value: materialId,
              items: controller.materials
                  .map(
                    (m) => DropdownMenuItem(
                      value: m.id,
                      child: Text('${m.name} (${m.unit})'),
                    ),
                  )
                  .toList(),
              onChanged: (v) => materialId = v,
              decoration: const InputDecoration(labelText: 'Material'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: amountCtrl,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Cantidad'),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: placeCtrl,
              decoration: const InputDecoration(labelText: 'Lugar (opcional)'),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.save),
                label: const Text('Guardar'),
                onPressed: () {
                  final amt = double.tryParse(amountCtrl.text);
                  if (materialId == null || amt == null || amt <= 0) {
                    Get.snackbar('Error', 'Revisa material y cantidad.');
                    return;
                  }
                  controller.createEntry(
                    materialId: materialId!,
                    amount: amt,
                    place: placeCtrl.text.trim().isEmpty
                        ? null
                        : placeCtrl.text.trim(),
                  );
                  Get.back(); // volver a la lista
                  Get.snackbar('Guardado', 'Entrada creada correctamente.');
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
