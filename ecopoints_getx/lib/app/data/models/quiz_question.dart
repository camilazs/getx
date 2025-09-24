class QuizQuestion {
  String id;
  String prompt;
  List<String> options; // 4
  int correctIndex;
  int attempts;
  int successes;

  QuizQuestion({
    required this.id,
    required this.prompt,
    required this.options,
    required this.correctIndex,
    this.attempts = 0,
    this.successes = 0,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'prompt': prompt,
    'options': options,
    'correctIndex': correctIndex,
    'attempts': attempts,
    'successes': successes,
  };

  factory QuizQuestion.fromMap(Map<String, dynamic> map) => QuizQuestion(
    id: map['id'],
    prompt: map['prompt'],
    options: List<String>.from(map['options']),
    correctIndex: map['correctIndex'],
    attempts: map['attempts'] ?? 0,
    successes: map['successes'] ?? 0,
  );
}
