// providers/analytics_provider.dart
import 'package:flutter/foundation.dart';

/// Модель статистики за день по конкретной модели
class DailyStats {
  final DateTime date;
  final String modelId;
  final int tokens;
  final double cost;

  DailyStats({
    required this.date,
    required this.modelId,
    required this.tokens,
    required this.cost,
  });
}

class AnalyticsProvider extends ChangeNotifier {
  final List<DailyStats> _stats = [];

  List<DailyStats> get stats => List.unmodifiable(_stats);

  void addStats({
    required DateTime date,
    required String modelId,
    required int tokens,
    required double cost,
  }) {
    _stats.add(DailyStats(
      date: date,
      modelId: modelId,
      tokens: tokens,
      cost: cost,
    ));
    notifyListeners();
  }

  int get totalTokens => _stats.fold(0, (sum, item) => sum + item.tokens);
  double get totalCost => _stats.fold(0.0, (sum, item) => sum + item.cost);

  /// Получить список всех моделей
  List<String> get allModels =>
      _stats.map((s) => s.modelId).toSet().toList();

  /// Получить статистику по модели
  List<DailyStats> getStatsByModel(String modelId) =>
      _stats.where((s) => s.modelId == modelId).toList();

  /// Демо-данные
  void addDemoData() {
    _stats.clear();
    final now = DateTime.now();
    final models = ['GPT-3.5', 'GPT-4', 'FreeModel'];

    for (int i = 0; i < 7; i++) {
      for (var model in models) {
        final isFree = model == 'FreeModel';
        _stats.add(DailyStats(
          date: now.subtract(Duration(days: i)),
          modelId: model,
          tokens: 100 + i * 50,
          cost: isFree ? 0.0 : 0.01 + i * 0.005,
        ));
      }
    }
    notifyListeners();
  }
}
