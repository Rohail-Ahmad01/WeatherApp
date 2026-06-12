import 'package:flutter/material.dart';
import '../models/weather_model.dart';
import '../services/weather_service.dart';


class WeatherViewModel extends ChangeNotifier {
  final WeatherService _weatherService = WeatherService();

  WeatherModel? _weather;
  bool _isLoading = false;
  String _errorMessage = '';

  // Getters for the View
  WeatherModel? get weather => _weather;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  // Main method to fetch weather
  Future<void> fetchWeather(String cityName) async {
    _setLoading(true);
    _errorMessage = '';
    notifyListeners();

    try {
      final weatherData = await _weatherService.fetchWeather(cityName);
      _weather = weatherData;
    } catch (e) {
      _errorMessage = e.toString();
      _weather = null;
    } finally {
      _setLoading(false);
    }
  } //end

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Optional: Clear any existing error
  void clearError() {
    _errorMessage = '';
    notifyListeners();
  }
}