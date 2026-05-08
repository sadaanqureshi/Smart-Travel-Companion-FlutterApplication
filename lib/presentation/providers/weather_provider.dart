import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart'; // debugPrint ke liye import kiya hai
import '../../data/models/weather_model.dart';
import '../../data/network/api_service.dart';

class WeatherProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();
  WeatherModel? _weather;
  bool _isLoading = false;
  String _errorMessage = ''; // Naya variable error handle karne ke liye

  WeatherModel? get weather => _weather;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> getWeather(String city) async {
    _isLoading = true;
    _errorMessage = ''; // Nayi call par purana error clear kar dein
    notifyListeners();
    
    try {
      _weather = await _apiService.fetchWeather(city);
    } catch (e) {
      _errorMessage = 'Weather data laane mein masla hua.';
      // print(e) ki jagah debugPrint use karein taake linter warning na de
      debugPrint('Weather Error: $e'); 
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}