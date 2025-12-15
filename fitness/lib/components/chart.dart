import 'package:flutter/material.dart';

class DoughnutChart extends StatelessWidget {
  final double value;
  final String label;
  final Color color;
  const DoughnutChart({
    super.key,
    required this.value,
    required this.color,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: TweenAnimationBuilder<double>(
        tween: Tween<double>(begin: 0, end: value),
        duration: const Duration(milliseconds: 1000),
        curve: Curves.easeOut,
        builder: (context, animatedValue, child) {
          return Column(
            children: [
              SizedBox(
                width: 65,
                height: 65,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    CircularProgressIndicator(
                      value: animatedValue,
                      color: color,
                      backgroundColor: color.withValues(alpha: 0.2),
                      semanticsLabel: '${(animatedValue * 100).toInt()}%',
                      strokeWidth: 14,
                      strokeCap: StrokeCap.round,
                    ),
                    Center(
                      child: Text(
                        '${(animatedValue * 100).toInt()}%',
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
