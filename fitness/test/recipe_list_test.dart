import 'dart:convert';
import 'package:fitness/recipes/data/source/remote_recipe_data_source.dart';
import 'package:fitness/recipes/presenter/provider/repository_providers.dart';
import 'package:fitness/recipes/presenter/widget/recipe_list_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

void main() {
  testWidgets('RecipeListWidget renders loading skeleton initially', (
    tester,
  ) async {
    await tester.pumpWidget(
      const ProviderScope(
        child: MaterialApp(home: Scaffold(body: RecipeListWidget())),
      ),
    );

    await tester.pump(); // Pump a frame to show the loading state

    // Initial state is Loading (triggered by ViewModel init)
    // We expect skeletons
    // We can just verify we don't see "No recipes found" or Error text.
    expect(find.text('No recipes found'), findsNothing);
    expect(find.text('Failed to load recipes:'), findsNothing);
  });

  testWidgets('RecipeListWidget renders recipes when data loads', (
    tester,
  ) async {
    final mockClient = MockClient((request) async {
      if (request.url.toString().contains('search.php')) {
        return http.Response(
          jsonEncode({
            'meals': [
              {'idMeal': '1', 'strMeal': 'Salmon Bowl', 'strMealThumb': 'url1'},
              {
                'idMeal': '2',
                'strMeal': 'Chicken Salad',
                'strMealThumb': 'url2',
              },
            ],
          }),
          200,
        );
      }
      if (request.url.toString().contains('lookup.php')) {
        // Return basic details
        return http.Response(
          jsonEncode({
            'meals': [
              {
                'idMeal': '1',
                'strMeal': 'Salmon',
                'strMealThumb': 'url',
                'strInstructions': 'Cook it',
              },
            ],
          }),
          200,
        );
      }
      return http.Response('Not Found', 404);
    });

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          recipeRemoteDataSourceProvider.overrideWith(
            (ref) => RemoteRecipeDataSource(mockClient),
          ),
        ],
        child: const MaterialApp(
          home: Scaffold(
            body: SingleChildScrollView(child: RecipeListWidget()),
          ),
        ),
      ),
    );

    // Pump to settle the microtask loading and animations
    await tester.pumpAndSettle();

    // Verify recipes are shown
    expect(find.text('Salmon Bowl'), findsOneWidget);
    expect(find.text('Chicken Salad'), findsOneWidget);
  });
}
