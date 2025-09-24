import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'settings_controller.dart';

class SettingsView extends GetView<SettingsController> {
  const SettingsView({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Get.find<ThemeController>();
    final jsonCtrl = TextEditingController();

    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            ListTile(
              title: const Text('Tema'),
              subtitle: const Text('Alternar claro/oscuro'),
              trailing: Obx(
                () => Switch(
                  value: theme.mode.value == ThemeMode.dark,
                  onChanged: (_) => theme.toggle(),
                ),
              ),
            ),
            const Divider(),
            ListTile(
              title: const Text('Exportar datos (consola)'),
              subtitle: const Text('Imprime JSON en la consola (Get.log)'),
              trailing: ElevatedButton(
                onPressed: () {
                  final j = controller.exportAll();
                  Get.log(j);
                  Get.snackbar('Exportado', 'JSON impreso en consola.');
                },
                child: const Text('Exportar'),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: jsonCtrl,
              maxLines: 6,
              decoration: const InputDecoration(
                labelText: 'Pega aquí el JSON para importar',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.upload),
                label: const Text('Importar'),
                onPressed: () {
                  final ok = controller.importAll(jsonCtrl.text);
                  Get.snackbar(
                    ok ? 'Importado' : 'Error',
                    ok ? 'Datos cargados' : 'JSON inválido',
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
