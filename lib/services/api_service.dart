import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/weather_model.dart';
import '../config.dart';

class ApiService {
  // TODO: Move this to a secure config file before git push [cite: 73]
  static const String apiKey = Config.apiKey; 
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  Future<Weather> fetchWeather(String city, bool isMetric) async {
    final units = isMetric ? 'metric' : 'imperial';
    final url = Uri.parse('$baseUrl?q=$city&units=$units&appid=$apiKey');

    try {
      final response = await http.get(url);

      if (response.statusCode == 200) {
        return Weather.fromJson(jsonDecode(response.body));
      } else if (response.statusCode == 404) {
        throw Exception('City not found. Please check spelling.'); // [cite: 47]
      } else {
        throw Exception('Failed to load weather'); // [cite: 48]
      }
    } catch (e) {
      throw Exception('Network error: $e'); // [cite: 46]
    }
  }
}