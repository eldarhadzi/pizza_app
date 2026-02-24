import 'package:public_repository/src/entities/macros_entity.dart';

class Macros {
  int calories;
  int carbs;
  int protein;
  int fat;

  Macros({
    required this.calories,
    required this.carbs,
    required this.protein,
    required this.fat,
  });

  MacrosEntity toEntity() {
    return MacrosEntity(
      calories: calories,
      carbs: carbs,
      protein: protein,
      fat: fat,
    );
  }

  static Macros fromEntity(MacrosEntity entity) {
    return Macros(
      calories: entity.calories,
      carbs: entity.carbs,
      protein: entity.protein,
      fat: entity.fat,
    );
  }
}

  