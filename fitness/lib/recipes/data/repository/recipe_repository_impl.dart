import 'package:fitness/core/state/resource_state.dart';
import 'package:fitness/recipes/data/model/recipe_model.dart';
import 'package:fitness/recipes/data/source/recipe_data_source.dart';
import 'package:fitness/recipes/domain/model/category_ui.dart';
import 'package:fitness/recipes/domain/model/recipe.dart';
import 'package:fitness/recipes/domain/repository/recipe_repository.dart';
import 'package:fitness/core/network/network_bound_resource.dart';

class RecipeRepositoryImpl implements RecipeRepository {
  final RecipeDataSource _localDataSource;
  final RecipeDataSource _remoteDataSource;
  final NetworkBoundResource _networkBoundResource;

  RecipeRepositoryImpl(
    this._localDataSource,
    this._remoteDataSource,
    this._networkBoundResource,
  );

  @override
  Future<Resource<List<Recipe>>> getRecipes({
    String category = 'Miscellaneous',
    String query = '',
  }) async {
    try {
      final remoteRecipes = await _networkBoundResource.getData(
        remoteCall: () => _remoteDataSource.getRecipes(category),
        localCall: () => _localDataSource.getRecipes(category),
        saveCall: (recipes) => _localDataSource.saveRecipes(recipes),
        forceCache: true,
      );

      var result = remoteRecipes;
      if (query.isNotEmpty) {
        result = remoteRecipes
            .where((r) => r.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }

      _fetchDetailsInBackground(result);

      return Success(_mapToDomain(result));
    } catch (e) {
      return Failure(e.toString());
    }
  }

  @override
  Future<Resource<Recipe>> getRecipeDetails(String id) async {
    try {
      // 1. Try Local
      try {
        final local = await _localDataSource.getRecipeDetails(id);
        if (local.calories != null) {
          return Success(_mapSingleToDomain(local));
        }
      } catch (_) {
        // Not found in local or incomplete
      }

      // 2. Fetch Remote
      final remote = await _remoteDataSource.getRecipeDetails(id);

      // 3. Save
      await _localDataSource.saveRecipes([remote]);

      return Success(_mapSingleToDomain(remote));
    } catch (e) {
      return Failure(e.toString());
    }
  }

  @override
  Future<Resource<List<CategoryUI>>> getCategories() async {
    try {
      final remoteCategories = await _remoteDataSource.getCategories();
      return Success(remoteCategories);
    } catch (e) {
      return Failure(e.toString());
    }
  }

  void _refreshRecipesInBackground(String category) async {
    try {
      final remoteRecipes = await _remoteDataSource.getRecipes(category);
      await _localDataSource.saveRecipes(remoteRecipes);
      _fetchDetailsInBackground(remoteRecipes);
    } catch (_) {
      // Ignore background errors
    }
  }

  void _fetchDetailsInBackground(List<RecipeModel> recipes) {
    final limit = recipes.length > 3 ? 2 : recipes.length;
    final fetchingDetails = recipes.sublist(0, limit);
    for (final recipe in fetchingDetails) {
      _networkBoundResource.getData(
        remoteCall: () => _remoteDataSource.getRecipeDetails(recipe.id),
        localCall: () => _localDataSource.getRecipeDetails(recipe.id),
        saveCall: (recipes) => _localDataSource.saveRecipes([recipes]),
        forceCache: true,
      );
    }
  }

  Recipe _mapSingleToDomain(RecipeModel m) {
    return Recipe(
      id: m.id,
      name: m.name,
      imageUrl: m.thumbUrl,
      calories: m.calories ?? 0,
      timeMinutes: m.timeMinutes ?? 0,
    );
  }
}

List<Recipe> _mapToDomain(List<RecipeModel> models) {
  return models
      .map(
        (m) => Recipe(
          id: m.id,
          name: m.name,
          imageUrl: m.thumbUrl,
          calories: m.calories ?? 0, // Default until fetched
          timeMinutes: m.timeMinutes ?? 0, // Default until fetched
        ),
      )
      .toList();
}
