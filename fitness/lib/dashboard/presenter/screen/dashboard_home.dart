import 'package:fitness/dashboard/domain/model/fitness_statistic.dart';
import 'package:fitness/dashboard/presenter/widget/user_card.dart';
import 'package:fitness/dashboard/presenter/widget/statistics.dart';
import 'package:fitness/recipes/presenter/widget/recipe_list_widget.dart';
import 'package:flutter/material.dart';

class DashboardHome extends StatelessWidget {
  const DashboardHome({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.only(bottom: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: UserCard(
                  name: 'Eugene', // Updated name to match mock
                  notifications: 28, // Updated count
                  thumbnail:
                      'https://t4.ftcdn.net/jpg/06/08/55/73/360_F_608557356_ELcD2pwQO9pduTRL30umabzgJoQn5fnd.jpg',
                ),
              ),
              const SizedBox(height: 24),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Statistics(
                  statistics: [
                    FitnessStatistic(
                      value: 0.25,
                      color: 0xFFFF0055, // Red/Pink
                      label: '25',
                    ),
                    FitnessStatistic(
                      value: 0.65,
                      color: 0xFFBBF246, // Light Green
                      label: '20k +',
                    ),
                    FitnessStatistic(
                      value: 0.75,
                      color: 0xFF00E0FF, // Cyan
                      label: '1.125 min',
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 32),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Recipes',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 16),
              const RecipeListWidget(),
            ],
          ),
        ),
      ),
    );
  }
}
