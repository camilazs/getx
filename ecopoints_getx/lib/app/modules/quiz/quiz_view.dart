import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'quiz_controller.dart';

class QuizView extends GetView<QuizController> {
  const QuizView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('EcoQuiz')),
      body: Obx(() {
        if (controller.questions.isEmpty)
          return const Center(child: Text('No hay preguntas disponibles.'));
        if (controller.finished.value) {
          return Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  'Puntaje: ${controller.score}/${controller.questions.length}',
                  style: Theme.of(context).textTheme.headlineMedium,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: controller.restart,
                  child: const Text('Reintentar'),
                ),
              ],
            ),
          );
        }
        final q = controller.current;
        return Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                'Pregunta ${controller.index.value + 1}/${controller.questions.length}',
              ),
              const SizedBox(height: 8),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    q.prompt,
                    style: Theme.of(context).textTheme.titleLarge,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              ...List.generate(
                q.options.length,
                (i) => Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: ElevatedButton(
                    onPressed: () => controller.answer(i),
                    child: Text(q.options[i]),
                  ),
                ),
              ),
            ],
          ),
        );
      }),
    );
  }
}
