import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/analytics_provider.dart';

/// Главная страница с кнопкой для генерации демо-статистики и навигацией
class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final analytics = Provider.of<AnalyticsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Главная"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text("Всего токенов: ${analytics.totalTokens}"),
            Text("Общая стоимость: \$${analytics.totalCost.toStringAsFixed(2)}"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                analytics.addDemoData();
              },
              child: const Text("Заполнить демо-статистику"),
            ),
          ],
        ),
      ),
    );
  }
}
