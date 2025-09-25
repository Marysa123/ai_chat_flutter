import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/analytics_provider.dart';

/// Экран для отображения статистики использования токенов по моделям
class UsageStatsScreen extends StatelessWidget {
  const UsageStatsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final analytics = Provider.of<AnalyticsProvider>(context);
    final models = analytics.allModels;

    return Scaffold(
      appBar: AppBar(
        title: const Text("Статистика использования"),
      ),
      body: ListView(
        children: models.map((model) {
          final stats = analytics.getStatsByModel(model)
            ..sort((a, b) => a.date.compareTo(b.date)); // сортируем по дате

          return ExpansionTile(
            title: Text(model),
            children: stats.map((stat) {
              return ListTile(
                title: Text("${stat.date.toLocal().toString().split(' ')[0]}"),
                subtitle: Text("Токены: ${stat.tokens}, Стоимость: \$${stat.cost.toStringAsFixed(2)}"),
              );
            }).toList(),
          );
        }).toList(),
      ),
    );
  }
}
