import 'package:fitness/recipes/data/model/recipe_model.dart';
import 'package:fitness/recipes/domain/model/category_ui.dart';

abstract class RecipeDataSource {
  Future<List<RecipeModel>> getRecipes(String category);
  Future<RecipeModel> getRecipeDetails(String id);
  Future<void> saveRecipes(List<RecipeModel> recipes);
  Future<List<CategoryUI>> getCategories();
}

class InMemoryRecipeDataSource implements RecipeDataSource {
  final Map<String, RecipeModel> _cache = {};

  @override
  Future<List<RecipeModel>> getRecipes(String category) async {
    final data = _cache.values
        .where((element) => element.category == category)
        .toList();
    if (data.isNotEmpty) {
      return data;
    }

    throw Exception('Recipes not found in cache');
  }

  @override
  Future<RecipeModel> getRecipeDetails(String id) async {
    if (_cache.containsKey(id)) {
      return _cache[id]!;
    }
    throw Exception('Recipe not found in cache');
  }

  @override
  Future<void> saveRecipes(List<RecipeModel> recipes) async {
    for (var recipe in recipes) {
      // Preserve existing details (calories/time) if updating
      if (_cache.containsKey(recipe.id)) {
        final existing = _cache[recipe.id]!;
        _cache[recipe.id] = RecipeModel(
          id: recipe.id,
          name: recipe.name,
          thumbUrl: recipe.thumbUrl,
          calories: existing.calories ?? recipe.calories,
          timeMinutes: existing.timeMinutes ?? recipe.timeMinutes,
          category: recipe.category,
        );
      } else {
        _cache[recipe.id] = recipe;
      }
    }
  }

  @override
  Future<List<CategoryUI>> getCategories() async {
    return [
      CategoryUI(
        id: '1',
        name: 'All',
        thumbUrl: 'https://www.themealdb.com/images/category/seafood.png',
      ),
      CategoryUI(
        id: '2',
        name: 'Seafood',
        thumbUrl: 'https://www.themealdb.com/images/category/seafood.png',
      ),
      CategoryUI(
        id: '3',
        name: 'Beef',
        thumbUrl: 'https://www.themealdb.com/images/category/beef.png',
      ),
    ];
  }
}
