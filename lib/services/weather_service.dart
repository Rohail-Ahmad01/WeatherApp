import 'dart:convert';
import 'package:http/http.dart' as http;

import '../api_key.dart';
import '../models/weather_model.dart';
 // Import the file with your key

class WeatherService {
  static const String _baseUrl = 'api.openweathermap.org';
  static const String _path = '/data/2.5/weather';

  Future<WeatherModel> fetchWeather(String cityName) async {
    final Uri uri = Uri.https(
      _baseUrl,
      _path,
      {
        'q': cityName,
        'appid': openWeatherApiKey,
        'units': 'metric', // For Celsius. Use 'imperial' for Fahrenheit.
      },
    );

    try {
      final response = await http.get(uri);
      if (response.statusCode == 200) {
        return WeatherModel.fromJson(jsonDecode(response.body));
      } else {
        throw Exception('Failed to load weather: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Network error: $e');
    }
  }
}
