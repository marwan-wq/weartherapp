import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(title: const Text("SETTINGS")),
      body: Container(
        color: const Color(0xFF1A1A2E),
        child: ListView(
          children: [
            SwitchListTile(
              activeThumbColor: const Color(0xFFE94560),
              title: const Text("Use Metric Units (°C)", style: TextStyle(color: Colors.white)),
              subtitle: const Text("Turn off for Imperial (°F)", style: TextStyle(color: Colors.white54)),
              value: provider.isMetric,
              onChanged: (val) => provider.toggleUnit(), // [cite: 36-38]
            ),
          ],
        ),
      ),
    );
  }
}