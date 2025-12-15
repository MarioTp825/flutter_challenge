import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:fitness/core/network/network_info.dart';
import 'package:fitness/recipes/data/repository/recipe_repository_impl.dart';
import 'package:fitness/recipes/data/source/recipe_data_source.dart';
import 'package:fitness/recipes/data/source/remote_recipe_data_source.dart';
import 'package:fitness/recipes/domain/repository/recipe_repository.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:fitness/core/network/network_bound_resource.dart';
import 'package:http/http.dart' as http;

final recipeLocalDataSourceProvider = Provider<RecipeDataSource>((ref) {
  return InMemoryRecipeDataSource();
});

final recipeRemoteDataSourceProvider = Provider<RecipeDataSource>((ref) {
  return RemoteRecipeDataSource(http.Client());
});

final recipeRepositoryProvider = Provider<RecipeRepository>((ref) {
  return RecipeRepositoryImpl(
    ref.read(recipeLocalDataSourceProvider),
    ref.read(recipeRemoteDataSourceProvider),
    ref.read(networkBoundResourceProvider),
  );
});

final networkInfoProvider = Provider<NetworkInfo>((ref) {
  return NetworkInfo(Connectivity());
});

final networkBoundResourceProvider = Provider<NetworkBoundResource>((ref) {
  return NetworkBoundResource(ref.read(networkInfoProvider));
});
