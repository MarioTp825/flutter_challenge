import 'package:fitness/recipes/presenter/provider/recipe_view_model.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final recipeViewModelProvider = NotifierProvider<RecipeViewModel, RecipeState>(
  () {
    return RecipeViewModel();
  },
);
