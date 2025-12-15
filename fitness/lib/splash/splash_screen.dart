import 'package:fitness/recipes/presenter/provider/recipe_providers.dart';
import 'package:fitness/route/app_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class SplashScreen extends ConsumerStatefulWidget {
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() => _loadData());
  }

  Future<void> _loadData() async {
    // Start fetching data early
    final recipeViewModel = ref.read(recipeViewModelProvider.notifier);

    // Here we can call apis or data bases and not wait for it to finish
    recipeViewModel.loadRecipes();

    // We do need to wait for categories to load because our app depends on it
    await recipeViewModel.loadCategories();

    if (mounted) {
      Navigator.of(context).pushReplacementNamed(AppRoute.home);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.fitness_center,
              size: 80,
              color: Color(0xFFBBF246),
            ),
            const SizedBox(height: 24),
            const Text(
              'FITNESS APP',
              style: TextStyle(
                color: Colors.white,
                fontSize: 24,
                fontWeight: FontWeight.bold,
                letterSpacing: 2,
              ),
            ),
            const SizedBox(height: 48),
            CircularProgressIndicator(
              color: const Color.fromARGB(255, 34, 37, 28),
              strokeWidth: 3,
            ),
          ],
        ),
      ),
    );
  }
}
