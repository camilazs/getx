import 'dart:math';
import '../models/quiz_question.dart';
import 'storage_service.dart';

class QuizService {
  final StorageService storage;
  final String _key = 'ecopoints_quiz_v1';
  QuizService(this.storage);

  List<QuizQuestion> load() {
    final raw = storage.read<List>(_key) ?? [];
    if (raw.isEmpty) {
      final seed = _seed();
      save(seed);
      return seed;
    }
    return raw
        .map((e) => QuizQuestion.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  void save(List<QuizQuestion> qs) {
    storage.write(_key, qs.map((e) => e.toMap()).toList());
  }

  List<QuizQuestion> pickRandom(int count) {
    final all = load();
    all.shuffle(Random());
    return all.take(count.clamp(1, all.length)).toList();
  }

  List<QuizQuestion> _seed() => [
    QuizQuestion(
      id: 'q1',
      prompt: '¿En qué contenedor va el vidrio?',
      options: ['Verde', 'Azul', 'Gris', 'Rojo'],
      correctIndex: 0,
    ),
    QuizQuestion(
      id: 'q2',
      prompt: '¿Qué no debe ir al contenedor de papel?',
      options: [
        'Cartón',
        'Periódico',
        'Papel higiénico usado',
        'Hojas blancas',
      ],
      correctIndex: 2,
    ),
    QuizQuestion(
      id: 'q3',
      prompt: '¿El aceite usado de cocina dónde va?',
      options: [
        'Desagüe',
        'Orgánicos',
        'Punto limpio/reciclaje especial',
        'Vidrio',
      ],
      correctIndex: 2,
    ),
    QuizQuestion(
      id: 'q4',
      prompt: '¿Las pilas se disponen en…?',
      options: [
        'Residuos peligrosos / puntos especiales',
        'Orgánicos',
        'Vidrio',
        'Papel',
      ],
      correctIndex: 0,
    ),
  ];
}
