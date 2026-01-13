import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/weather_model.dart';  // Fixed: Assuming your model file is named 'weather_model.dart'

class WeatherService {
  // Your OpenWeatherMap API key (ensure it's valid and activated)
  // WARNING: In production, store this securely (e.g., via environment variables) to avoid exposing it.
  static const String apiKey = '4bca9134bb0065ddec39078a5a068dd7';
  static const String baseUrl = 'https://api.openweathermap.org/data/2.5/weather';

  static Future<Weather> getWeather(String cityName) async {
    try {
      final String url = '$baseUrl?q=$cityName&appid=$apiKey&units=metric';

      if (kIsWeb) {
       String url = 'https://corsproxy.io/?' + Uri.encodeComponent(url);
      }

      final http.Response response = await http.get(
        Uri.parse(url),
        headers: {'Content-Type': 'application/json'},  // Fixed: Capitalized for standard HTTP headers
      );

      if (response.statusCode == 200) {
        final Map<String, dynamic> data = json.decode(response.body);
        return Weather.fromJson(data);
      } else if (response.statusCode == 404) {
        throw Exception('City not found: $cityName');
      } else {
        throw Exception('Failed to load weather data: HTTP ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Failed to load weather data for $cityName: $e');
    }
  }
}