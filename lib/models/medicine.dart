class Medicine {
  final String id;
  final String name;
  final String category;
  final String unit;

  Medicine({
    required this.id,
    required this.name,
    required this.category,
    required this.unit,
  });

  Map<String, dynamic> toMap() {
    return {'id': id, 'name': name, 'category': category, 'unit': unit};
  }

  factory Medicine.fromMap(Map<String, dynamic> map) {
    return Medicine(
      id: map['id'] as String,
      name: map['name'] as String,
      category: map['category'] as String,
      unit: map['unit'] as String,
    );
  }

  @override
  String toString() {
    return 'Medicine(id: $id, name: $name, category: $category, unit: $unit)';
  }
}
