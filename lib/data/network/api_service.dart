import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/place_model.dart';
import '../models/weather_model.dart'; // Agar weather model yahan import hai toh rehne dena

class ApiService {
  
  // NAYA FUNCTION: SerpApi se Google Images fetch karne ke liye
  Future<List<PlaceModel>> fetchPlaces() async {
    // Yahan apni SerpApi.com wali key paste karna
    const apiKey = '76bcac860dead50677be1a46398ea5c429e6401ef5afc5d67905e041295f537c'; 
    
    // Hum Google Images se "beautiful tourist places" search karwa rahe hain
    const query = 'beautiful tourist destinations nature'; 
    final url = 'https://serpapi.com/search.json?engine=google_images&q=$query&api_key=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      
      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        
        // SerpApi humein 'images_results' ki array deta hai
        final List imagesResults = data['images_results'];

        final List<String> fakeLocations = [
          'New Zealand', 'Greece', 'Japan', 'Canada', 'Switzerland', 'Norway'
        ];

        // Hum top 15 results ko apne PlaceModel mein convert kar rahe hain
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

  // --- Weather wala function waisa hi rahega jaisa pehle tha ---
  Future<WeatherModel> fetchWeather(String city) async {
    final apiKey = 'c1eefdb44c490c74af9f1b64bc9f2bd2'; // Tumhari weather key
    final url = 'https://api.openweathermap.org/data/2.5/weather?q=$city&units=metric&appid=$apiKey';

    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return WeatherModel.fromJson(json.decode(response.body));
      } else {
        throw Exception('Weather load nahi ho saka');
      }
    } catch (e) {
      throw Exception('Weather Error: $e');
    }
  }
}