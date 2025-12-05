import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/weather_provider.dart';
import 'details_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final TextEditingController _controller = TextEditingController();

  void _searchAndNavigate(String city) async {
    if (city.isEmpty) return;
    final provider = Provider.of<WeatherProvider>(context, listen: false);
    await provider.searchCity(city);

    if (provider.error.isEmpty && mounted) {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const DetailsScreen()),
      );
    } else if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.error), backgroundColor: Colors.redAccent),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("NEON WEATHER", style: TextStyle(letterSpacing: 2, fontWeight: FontWeight.bold)),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings, color: Color(0xFF4DD0E1)),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
          )
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1A1A2E), Color(0xFF16213E)],
          ),
        ),
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SEARCH BAR [cite: 18]
            TextField(
              controller: _controller,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                filled: true,
                fillColor: Colors.white.withOpacity(0.05),
                hintText: "Search City...",
                hintStyle: const TextStyle(color: Colors.white54),
                prefixIcon: const Icon(Icons.search, color: Color(0xFFE94560)),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(15),
                  borderSide: BorderSide.none,
                ),
                suffixIcon: IconButton(
                  icon: const Icon(Icons.arrow_forward, color: Color(0xFF4DD0E1)),
                  onPressed: () => _searchAndNavigate(_controller.text),
                ),
              ),
              onSubmitted: _searchAndNavigate,
            ),
            const SizedBox(height: 30),
            const Text("FAVORITES", style: TextStyle(color: Colors.white54, letterSpacing: 1.5, fontSize: 12)),
            const SizedBox(height: 10),
            
            // FAVORITES LIST 
            Expanded(
              child: provider.favorites.isEmpty
                  ? const Center(child: Text("No favorites saved yet.", style: TextStyle(color: Colors.white30)))
                  : ListView.builder(
                      itemCount: provider.favorites.length,
                      itemBuilder: (context, index) {
                        final city = provider.favorites[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 12),
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
                          color: Colors.white.withOpacity(0.05),
                          child: ListTile(
                            leading: const Icon(Icons.location_city, color: Color(0xFFE94560)),
                            title: Text(city, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.white30),
                            onTap: () => _searchAndNavigate(city), // [cite: 34]
                          ),
                        );
                      },
                    ),
            ),
          ],
        ),
      ),
    );
  }
}