class NutritionInfo {
  final double? calories;
  final double? protein;
  final double? fat;
  final double? carbs;

  NutritionInfo({
    this.calories,
    this.protein,
    this.fat,
    this.carbs,
  });

  factory NutritionInfo.fromJson(Map<String, dynamic> json) {
    return NutritionInfo(
      calories: json['calories']?.toDouble(),
      protein:  json['protein']?.toDouble(),
      fat:      json['fat']?.toDouble(),
      carbs:    json['carbs']?.toDouble(),
    );
  }
}

class PredictionResult {
  final int rank;
  final String foodName;
  final double confidence;
  final NutritionInfo nutrition;

  PredictionResult({
    required this.rank,
    required this.foodName,
    required this.confidence,
    required this.nutrition,
  });

  factory PredictionResult.fromJson(Map<String, dynamic> json) {
    return PredictionResult(
      rank:       json['rank'],
      foodName:   json['food_name'],
      confidence: json['confidence'].toDouble(),
      nutrition:  NutritionInfo.fromJson(json['nutrition'] ?? {}),
    );
  }

  // Tên hiển thị đẹp hơn: "com_tam" → "Com Tam"
  String get displayName {
    return foodName
        .split('_')
        .map((w) => w.isEmpty ? '' : w[0].toUpperCase() + w.substring(1))
        .join(' ');
  }
}