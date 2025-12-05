import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/weather_model.dart';
import '../services/api_service.dart';

class WeatherProvider with ChangeNotifier {
  final ApiService _apiService = ApiService();
  
  Weather? _currentWeather;
  bool _isLoading = false;
  String _error = '';
  bool _isMetric = true; // Default to Celsius [cite: 37]
  List<String> _favorites = [];

  Weather? get currentWeather => _currentWeather;
  bool get isLoading => _isLoading;
  String get error => _error;
  bool get isMetric => _isMetric;
  List<String> get favorites => _favorites;

  WeatherProvider() {
    _loadPreferences();
  }

  // Fetch Weather Logic
  Future<void> searchCity(String city) async {
    _isLoading = true;
    _error = '';
    notifyListeners();

    try {
      _currentWeather = await _apiService.fetchWeather(city, _isMetric);
    } catch (e) {
      _error = e.toString().replaceAll("Exception: ", "");
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Toggle Unit (C/F) 
  void toggleUnit() {
    _isMetric = !_isMetric;
    _savePreferences();
    // Refresh data if loaded
    if (_currentWeather != null) {
      searchCity(_currentWeather!.cityName);
    }
    notifyListeners();
  }

  // Favorites Logic [cite: 32, 56]
  void toggleFavorite(String city) {
    if (_favorites.contains(city)) {
      _favorites.remove(city);
    } else {
      _favorites.add(city);
    }
    _savePreferences();
    notifyListeners();
  }

  // Persistence 
  Future<void> _loadPreferences() async {
    final prefs = await SharedPreferences.getInstance();
    _isMetric = prefs.getBool('isMetric') ?? true;
    _favorites = prefs.getStringList('favorites') ?? [];
    notifyListeners();
  }

  Future<void> _savePreferences() async {
    final prefs = await SharedPreferences.getInstance();
    prefs.setBool('isMetric', _isMetric);
    prefs.setStringList('favorites', _favorites);
  }
}