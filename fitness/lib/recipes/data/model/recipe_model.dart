class RecipeModel {
  final String id;
  final String name;
  final String thumbUrl;
  final int? calories; // Not in API, will be mocked/null
  final int? timeMinutes;
  final String category;

  const RecipeModel({
    required this.id,
    required this.name,
    required this.thumbUrl,
    this.calories,
    this.timeMinutes,
    this.category = 'Miscellaneous',
  });

  factory RecipeModel.fromJson(Map<String, dynamic> json, String? category) {
    return RecipeModel(
      id: json['idMeal'] ?? '',
      name: json['strMeal'] ?? '',
      thumbUrl: json['strMealThumb'] ?? '',
      category: category ?? 'Miscellaneous',
    );
  }

  Map<String, dynamic> toJson() {
    return {'idMeal': id, 'strMeal': name, 'strMealThumb': thumbUrl};
  }
}
