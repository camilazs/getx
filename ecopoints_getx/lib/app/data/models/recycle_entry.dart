class RecycleEntry {
  String id;
  String materialId;
  double amount; // 1.5 kg o 2 ud
  String dateIso; // 'YYYY-MM-DD'
  String? photoPath;
  String? place;
  int points; // calculado al crear/editar

  RecycleEntry({
    required this.id,
    required this.materialId,
    required this.amount,
    required this.dateIso,
    this.photoPath,
    this.place,
    required this.points,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'materialId': materialId,
    'amount': amount,
    'dateIso': dateIso,
    'photoPath': photoPath,
    'place': place,
    'points': points,
  };

  factory RecycleEntry.fromMap(Map<String, dynamic> map) => RecycleEntry(
    id: map['id'],
    materialId: map['materialId'],
    amount: (map['amount'] as num).toDouble(),
    dateIso: map['dateIso'],
    photoPath: map['photoPath'],
    place: map['place'],
    points: map['points'],
  );
}
