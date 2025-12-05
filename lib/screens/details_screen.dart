import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import '../providers/weather_provider.dart';

class DetailsScreen extends StatelessWidget {
  const DetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);
    final weather = provider.currentWeather;

    if (weather == null) return const Scaffold(body: Center(child: CircularProgressIndicator()));

    final isFav = provider.favorites.contains(weather.cityName);
    final unit = provider.isMetric ? "°C" : "°F";
    
    // Time formatting [cite: 30]
    final localTime = DateTime.now().toUtc().add(Duration(seconds: weather.timezone));
    final formattedTime = DateFormat('hh:mm a').format(localTime);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(isFav ? Icons.favorite : Icons.favorite_border, color: const Color(0xFFE94560)),
            onPressed: () => provider.toggleFavorite(weather.cityName), // [cite: 32]
          )
        ],
      ),
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF0F3460), Color(0xFF533483)], // Creative Purple/Blue Gradient
          ),
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(weather.cityName.toUpperCase(), style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, letterSpacing: 2)),
                Text(formattedTime, style: const TextStyle(fontSize: 16, color: Colors.white70)),
                const SizedBox(height: 20),
                
                // Icon and Temp
                Image.network('https://openweathermap.org/img/wn/${weather.iconCode}@4x.png'), // [cite: 29]
                Text("${weather.temperature.toStringAsFixed(1)}$unit", style: const TextStyle(fontSize: 70, fontWeight: FontWeight.w100, color: Color(0xFF4DD0E1))),
                Text(weather.description.toUpperCase(), style: const TextStyle(fontSize: 18, color: Color(0xFFE94560), fontWeight: FontWeight.bold)),
                
                const SizedBox(height: 40),
                
                // Grid for Details [cite: 25-28]
                GridView.count(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  crossAxisCount: 2,
                  childAspectRatio: 1.5,
                  crossAxisSpacing: 15,
                  mainAxisSpacing: 15,
                  children: [
                    _infoCard("Feels Like", "${weather.feelsLike}$unit", Icons.thermostat),
                    _infoCard("Humidity", "${weather.humidity}%", Icons.water_drop),
                    _infoCard("Wind", "${weather.windSpeed} ${provider.isMetric ? 'm/s' : 'mph'}", Icons.air),
                    _infoCard("Sunrise", DateFormat('hh:mm a').format(DateTime.fromMillisecondsSinceEpoch(weather.sunrise * 1000, isUtc: true).add(Duration(seconds: weather.timezone))), Icons.wb_sunny),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoCard(String title, String value, IconData icon) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.1)),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: Colors.white70, size: 24),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(color: Colors.white54, fontSize: 12)),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}