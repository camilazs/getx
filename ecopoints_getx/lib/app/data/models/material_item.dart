class MaterialItem {
  String id;
  String name; // "Plástico"
  String unit; // "kg" | "ud"
  int pointsPerUnit; // puntos por unidad
  String colorHex; // para UI (ej: "#1E88E5")

  MaterialItem({
    required this.id,
    required this.name,
    required this.unit,
    required this.pointsPerUnit,
    required this.colorHex,
  });

  Map<String, dynamic> toMap() => {
    'id': id,
    'name': name,
    'unit': unit,
    'pointsPerUnit': pointsPerUnit,
    'colorHex': colorHex,
  };

  factory MaterialItem.fromMap(Map<String, dynamic> map) => MaterialItem(
    id: map['id'],
    name: map['name'],
    unit: map['unit'],
    pointsPerUnit: map['pointsPerUnit'],
    colorHex: map['colorHex'],
  );
}
