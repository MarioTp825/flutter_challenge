import 'package:fitness/core/state/resource_state.dart';
import 'package:fitness/recipes/domain/model/category_ui.dart';
import 'package:fitness/recipes/domain/model/recipe.dart';
import 'package:fitness/recipes/domain/repository/recipe_repository.dart';
import 'package:fitness/recipes/presenter/provider/repository_providers.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

const String miscellaneousId = 'Miscellaneous';

// State class for ViewModel
class RecipeState {
  final Resource<List<Recipe>> recipes;
  final String selectedCategory;
  final String searchQuery;

  final Resource<List<CategoryUI>> categories;

  const RecipeState({
    this.recipes = const Loading(),
    this.selectedCategory = miscellaneousId,
    this.searchQuery = '',
    this.categories = const Loading(),
  });

  RecipeState copyWith({
    Resource<List<Recipe>>? recipes,
    Resource<List<CategoryUI>>? categories,
    String? selectedCategory,
    String? searchQuery,
  }) {
    return RecipeState(
      recipes: recipes ?? this.recipes,
      categories: categories ?? this.categories,
      selectedCategory: selectedCategory ?? this.selectedCategory,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }
}

// ViewModel (Notifier)
class RecipeViewModel extends Notifier<RecipeState> {
  late final RecipeRepository _repository;

  @override
  RecipeState build() {
    // Initialize repository from ref
    _repository = ref.read(recipeRepositoryProvider);
    // Load initial data
    Future.microtask(() => loadRecipes());
    Future.microtask(() => loadCategories());
    return const RecipeState();
  }

  Future<void> loadCategories() async {
    state = state.copyWith(categories: const Loading());
    final result = await _repository.getCategories();
    state = state.copyWith(categories: result);
  }

  Future<void> loadRecipes() async {
    state = state.copyWith(recipes: const Loading());
    final result = await _repository.getRecipes(
      category: state.selectedCategory,
      query: state.searchQuery,
    );
    state = state.copyWith(recipes: result);
  }

  void updateCategory(String category) {
    if (state.selectedCategory == category) return;
    state = state.copyWith(selectedCategory: category);
    loadRecipes();
  }

  void updateSearch(String query) {
    if (state.searchQuery == query) return;
    state = state.copyWith(searchQuery: query);
    loadRecipes();
  }
}
