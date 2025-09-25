import 'package:flutter/foundation.dart';

/// Провайдер для управления настройками провайдера (например, OpenRouter или другое API).
class SettingsProvider extends ChangeNotifier {
  String _selectedProvider = "OpenRouter";
  String _apiKey = "";

  String get selectedProvider => _selectedProvider;
  String get apiKey => _apiKey;

  /// Устанавливаем текущего провайдера
  void setProvider(String provider) {
    _selectedProvider = provider;
    notifyListeners();
  }

  /// Устанавливаем API ключ
  void setApiKey(String key) {
    _apiKey = key;
    notifyListeners();
  }
}
