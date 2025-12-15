class Recipe {
  final String id;
  final String name;
  final String imageUrl;
  final int calories;
  final int timeMinutes;

  const Recipe({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.calories,
    required this.timeMinutes,
  });

  factory Recipe.empty() {
    return const Recipe(
      id: '',
      name: '',
      imageUrl: '',
      calories: 0,
      timeMinutes: 0,
    );
  }
}
