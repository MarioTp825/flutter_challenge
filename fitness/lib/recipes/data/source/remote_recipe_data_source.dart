import 'dart:convert';
import 'dart:math';
import 'package:fitness/recipes/data/model/category_model.dart';
import 'package:fitness/recipes/data/model/recipe_detail_model.dart';
import 'package:fitness/recipes/data/model/recipe_model.dart';
import 'package:fitness/recipes/data/source/recipe_data_source.dart';
import 'package:fitness/recipes/domain/model/category_ui.dart';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;

class RemoteRecipeDataSource implements RecipeDataSource {
  final http.Client client;
  final String _baseUrl = 'https://www.themealdb.com/api/json/v1/1';

  RemoteRecipeDataSource(this.client);

  @override
  Future<List<RecipeModel>> getRecipes(String category) async {
    final url = '$_baseUrl/filter.php?c=$category';

    final response = await client.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final msg = '${response.body}|$category';
      final data = await compute(_mapJsonToRecipes, msg);
      return data;
    } else {
      throw Exception('Failed to load recipes');
    }
  }

  @override
  Future<RecipeModel> getRecipeDetails(String id) async {
    final url = '$_baseUrl/lookup.php?i=$id';
    final response = await client.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final meals = data['meals'] as List<dynamic>?;
      if (meals != null && meals.isNotEmpty) {
        final item = RecipeDetailModel.fromJson(meals.first);

        // Mock calories and time as API doesn't provide them
        final randomCal = 100 + Random(id.hashCode).nextInt(500);
        final randomTime = 10 + Random(id.hashCode).nextInt(50);

        return RecipeModel(
          id: item.id,
          name: item.name,
          thumbUrl: item.thumbUrl ?? '',
          calories: randomCal,
          timeMinutes: randomTime,
          category: item.category ?? '',
        );
      }
      throw Exception('Recipe not found');
    } else {
      throw Exception('Failed to load recipe details');
    }
  }

  @override
  Future<List<CategoryUI>> getCategories() async {
    final url = '$_baseUrl/categories.php';
    final response = await client.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final categories = CategoryResponse.fromJson(data);

      if (categories.categories.isEmpty) return [];

      return _mapCategoriesToUI(categories);
    } else {
      throw Exception('Failed to load categories');
    }
  }

  List<CategoryUI> _mapCategoriesToUI(CategoryResponse categories) {
    return categories.categories
        .map(
          (category) => CategoryUI(
            id: category.id,
            name: category.name,
            thumbUrl: category.thumbUrl,
          ),
        )
        .toList();
  }

  @override
  Future<void> saveRecipes(List<RecipeModel> recipes) async {
    // Remote source doesn't save to server in this demo
  }
}

List<RecipeModel> _mapJsonToRecipes(String response) {
  final msg = response.split('|');
  final data = json.decode(msg[0]);
  final meals = data['meals'] as List<dynamic>?;

  if (meals == null) return [];

  return meals.map((json) => RecipeModel.fromJson(json, msg[1])).toList();
}
