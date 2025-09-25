import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/settings_provider.dart';

/// Экран для выбора провайдера и ввода API ключа
class ProviderSettingsScreen extends StatelessWidget {
  const ProviderSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final settings = Provider.of<SettingsProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("Настройки провайдера"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            DropdownButton<String>(
              value: settings.selectedProvider,
              items: const [
                DropdownMenuItem(
                  value: "OpenRouter",
                  child: Text("OpenRouter"),
                ),
                DropdownMenuItem(
                  value: "CustomGPT",
                  child: Text("Custom GPT"),
                ),
              ],
              onChanged: (val) {
                if (val != null) settings.setProvider(val);
              },
            ),
            const SizedBox(height: 16),
            TextField(
              decoration: const InputDecoration(
                labelText: "API Key",
                border: OutlineInputBorder(),
              ),
              onChanged: settings.setApiKey,
            ),
            const SizedBox(height: 16),
            Text("Текущий ключ: ${settings.apiKey.isEmpty ? "не установлен" : settings.apiKey}"),
          ],
        ),
      ),
    );
  }
}
