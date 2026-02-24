class MacrosEntity {
  int calories;
  int carbs;
  int protein;
  int fat;

  MacrosEntity({
    required this.calories,
    required this.carbs,
    required this.protein,
    required this.fat,
  });

  Map<String, Object> toDocument() {
    return {
      'calories': calories,
      'carbs': carbs,
      'protein': protein,
      'fat': fat,
    };
  }

  static MacrosEntity fromDocument(Map<String, dynamic> doc) {
    return MacrosEntity(
      calories: doc['calories'] as int,
      carbs: doc['carbs'] as int,
      protein: doc['protein'] as int,
      fat: doc['fat'] as int,
    );
  }
}