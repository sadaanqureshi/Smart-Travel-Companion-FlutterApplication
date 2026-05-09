import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import '../../data/models/weather_model.dart';
import '../../data/network/api_service.dart';

class WeatherProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  WeatherModel? _weather;
  bool _isLoading = false;
  String _errorMessage = ''; 

  WeatherModel? get weather => _weather;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> getWeather(String city) async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    try {
      _weather = await _apiService.fetchWeather(city);
    } catch (e) {
      _errorMessage = 'Weather data laane mein masla hua.';
      debugPrint('Weather Error: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
