import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place_model.dart';
import '../models/weather_model.dart';

class ApiService {
  
  Future<List<PlaceModel>> fetchPlaces() async {
    const apiKey = '76bcac860dead50677be1a46398ea5c429e6401ef5afc5d67905e041295f537c'; 
    
    const query = 'beautiful tourist destinations nature'; 
    final url = 'https://serpapi.com/search.json?engine=google_images&q=$query&api_key=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        final List imagesResults = data['images_results'];

        final List<String> fakeLocations = [
          'New Zealand', 'Greece', 'Japan', 'Canada', 'Switzerland', 'Norway'
        ];

        return imagesResults.take(15).map((img) {
          return PlaceModel(
            id: imagesResults.indexOf(img),
            title: img['title']?.toString().split('-').first.trim() ?? 'Beautiful Place',
            url: img['original'] ?? 'https://via.placeholder.com/400',
            location: fakeLocations[imagesResults.indexOf(img) % fakeLocations.length],
          );
        }).toList();
      } else {
        throw Exception('Failed to load places from SERP API');
      }
    } catch (e) {
      throw Exception('API Error: $e');
    }
  }

  Future<WeatherModel> fetchWeather(String city) async {
    final apiKey = 'c1eefdb44c490c74af9f1b64bc9f2bd2'; 
    final url = 'https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&appid=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return WeatherModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Weather could not load');
      }
    } catch (e) {
      throw Exception('Weather Error: $e');
    }
  }
}