import 'package:get/get.dart';
import '../../data/models/quiz_question.dart';
import '../../data/services/storage_service.dart';
import '../../data/services/quiz_service.dart';

class QuizController extends GetxController {
  late final QuizService service;
  final questions = <QuizQuestion>[].obs;
  final index = 0.obs;
  final score = 0.obs;
  final finished = false.obs;

  @override
  void onInit() {
    service = QuizService(Get.find<StorageService>());
    questions.value = service.pickRandom(10);
    super.onInit();
  }

  QuizQuestion get current => questions[index.value];

  void answer(int i) {
    final q = current;
    q.attempts++;
    if (i == q.correctIndex) {
      q.successes++;
      score.value++;
    }
    questions.refresh();
    service.save(questions);

    if (index.value == questions.length - 1) {
      finished.value = true;
    } else {
      index.value++;
    }
  }

  void restart() {
    score.value = 0;
    index.value = 0;
    finished.value = false;
    questions.value = service.pickRandom(10);
  }
}
