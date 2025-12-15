import 'package:fitness/dashboard/domain/model/fitness_statistic.dart';
import 'package:fitness/dashboard/presenter/widget/statistics.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Statistics widget renders correctly', (
    WidgetTester tester,
  ) async {
    final statistics = [
      const FitnessStatistic(value: 0.25, color: 0xFFFF0000, label: 'Running'),
      const FitnessStatistic(value: 0.50, color: 0xFF00FF00, label: 'Cycling'),
      const FitnessStatistic(value: 0.75, color: 0xFF0000FF, label: 'Swimming'),
    ];

    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(body: Statistics(statistics: statistics)),
      ),
    );

    // Verify Header
    expect(find.text('Current'), findsOneWidget);
    expect(find.text('3 active program'), findsOneWidget);
    expect(find.text('Add +'), findsOneWidget);

    // Verify Profile Icons (circles)
    expect(find.byType(CircleAvatar), findsNWidgets(3));

    // Verify Navigation
    expect(find.text('For the month'), findsOneWidget);
    expect(find.byIcon(Icons.chevron_left), findsOneWidget);
    expect(find.byIcon(Icons.chevron_right), findsOneWidget);

    // Verify Charts
    // Since it's a list view, we might need to scroll or just check if they are in tree.
    // Given the widget layout, they should be visible if screen size permits.
    // But let's just check if the text inside charts renders if we pump adequately.
    await tester.pumpAndSettle();

    // Verify Footer
    expect(find.text('Pause program'), findsOneWidget);
    expect(find.text('Change program'), findsOneWidget);
  });
}
