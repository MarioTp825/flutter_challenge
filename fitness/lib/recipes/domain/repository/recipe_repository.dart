import 'package:fitness/core/state/resource_state.dart';
import 'package:fitness/recipes/domain/model/category_ui.dart';
import 'package:fitness/recipes/domain/model/recipe.dart';

abstract class RecipeRepository {
  Future<Resource<List<Recipe>>> getRecipes({
    String category = 'Miscellaneous',
    String query = '',
  });

  Future<Resource<Recipe>> getRecipeDetails(String id);

  Future<Resource<List<CategoryUI>>> getCategories();
}
