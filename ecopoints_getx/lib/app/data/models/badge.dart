class Badge {
  String id;
  String title; // "7 Días Verdes"
  String description; // texto visible
  bool unlocked;
  String? unlockedAtIso;

  Badge({
    required this.id,
    required this.title,
    required this.description,
    this.unlocked = false,
    this.unlockedAtIso,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'title': title,
    'description': description,
    'unlocked': unlocked,
    'unlockedAtIso': unlockedAtIso,
  };

  factory Badge.fromMap(Map<String, dynamic> map) => Badge(
    id: map['id'],
    title: map['title'],
    description: map['description'],
    unlocked: map['unlocked'] ?? false,
    unlockedAtIso: map['unlockedAtIso'],
  );
}
