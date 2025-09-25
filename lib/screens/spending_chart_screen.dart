// screens/spending_chart_screen.dart
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../providers/analytics_provider.dart';

class SpendingChartScreen extends StatelessWidget {
  const SpendingChartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final analytics = Provider.of<AnalyticsProvider>(context);
    final models = analytics.allModels;

    return Scaffold(
      appBar: AppBar(
        title: const Text("График расходов"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: LineChart(
                LineChartData(
                  titlesData: FlTitlesData(
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 1,
                        getTitlesWidget: (value, meta) {
                          final index = value.toInt();
                          final dates = analytics.stats
                              .map((s) => s.date)
                              .toSet()
                              .toList()
                              .reversed
                              .toList();
                          if (index < 0 || index >= dates.length)
                            return const SizedBox.shrink();
                          final date = dates[index];
                          return Text("${date.month}/${date.day}",
                              style: const TextStyle(fontSize: 10));
                        },
                      ),
                    ),
                  ),
                  lineBarsData: models.map((model) {
                    final stats = analytics.getStatsByModel(model);
                    final dates = analytics.stats
                        .map((s) => s.date)
                        .toSet()
                        .toList()
                        .reversed
                        .toList();

                    final spots = List.generate(dates.length, (i) {
                      final date = dates[i];
                      final stat = stats.firstWhere(
                        (s) =>
                            s.date.year == date.year &&
                            s.date.month == date.month &&
                            s.date.day == date.day,
                        orElse: () =>
                            DailyStats(date: date, modelId: model, tokens: 0, cost: 0),
                      );
                      return FlSpot(i.toDouble(), stat.cost);
                    });

                    return LineChartBarData(
                      spots: spots,
                      isCurved: true,
                      barWidth: 2,
                      dotData: FlDotData(show: true),
                      color: Colors.primaries[models.indexOf(model) %
                          Colors.primaries.length],
                      belowBarData: BarAreaData(show: false),
                    );
                  }).toList(),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 8,
              children: models.map((model) {
                final color = Colors.primaries[models.indexOf(model) %
                    Colors.primaries.length];
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(width: 12, height: 12, color: color),
                    const SizedBox(width: 4),
                    Text(model, style: const TextStyle(fontSize: 12)),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}
