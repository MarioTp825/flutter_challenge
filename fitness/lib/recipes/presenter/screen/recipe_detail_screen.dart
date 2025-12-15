import 'package:cached_network_image/cached_network_image.dart';
import 'package:fitness/core/state/resource_state.dart';
import 'package:fitness/recipes/domain/model/recipe.dart';
import 'package:fitness/recipes/presenter/provider/repository_providers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class RecipeDetailScreen extends ConsumerStatefulWidget {
  final String recipeId;
  final String recipeName; // Passed for initial title/placeholder

  const RecipeDetailScreen({
    super.key,
    required this.recipeId,
    required this.recipeName,
  });

  @override
  ConsumerState<RecipeDetailScreen> createState() => _RecipeDetailScreenState();
}

class _RecipeDetailScreenState extends ConsumerState<RecipeDetailScreen> {
  Resource<Recipe> _state = const Loading();

  @override
  void initState() {
    super.initState();
    _loadDetails();
  }

  Future<void> _loadDetails() async {
    final repo = ref.read(recipeRepositoryProvider);
    final result = await repo.getRecipeDetails(widget.recipeId);
    if (mounted) {
      setState(() {
        _state = result;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black, // Dark theme
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        title: Text(
          widget.recipeName,
          style: const TextStyle(color: Colors.white),
        ),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: _buildBody(),
    );
  }

  Widget _buildBody() {
    if (_state is Loading) {
      return const Center(child: CircularProgressIndicator());
    } else if (_state is Failure) {
      return Center(
        child: Text(
          'Error: ${(_state as Failure).message}',
          style: const TextStyle(color: Colors.red),
        ),
      );
    } else if (_state is Success<Recipe>) {
      final recipe = (_state as Success<Recipe>).data;
      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CachedNetworkImage(
              imageUrl: recipe.imageUrl,
              width: double.infinity,
              height: 300,
              fit: BoxFit.cover,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    recipe.name,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _StatItem(
                        icon: Icons.local_fire_department,
                        label: '${recipe.calories} kcal',
                        color: Colors.orange,
                      ),
                      _StatItem(
                        icon: Icons.timer,
                        label: '${recipe.timeMinutes} min',
                        color: Colors.blue,
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Instructions',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Instructions are not provided by this API endpoint in this simplified view, but usually would appear here.',
                    style: TextStyle(color: Colors.grey),
                  ),
                ],
              ),
            ),
          ],
        ),
      );
    }
    return const SizedBox.shrink();
  }
}

class _StatItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color color;

  const _StatItem({
    required this.icon,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Icon(icon, color: color, size: 32),
        const SizedBox(height: 4),
        Text(
          label,
          style: const TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
