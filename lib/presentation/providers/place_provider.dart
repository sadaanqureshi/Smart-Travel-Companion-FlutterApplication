import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../data/models/place_model.dart';
import '../../data/network/api_service.dart';

class PlaceProvider extends ChangeNotifier {
  final ApiService _apiService = ApiService();

  List<PlaceModel> _places = [];
  bool _isLoading = false;
  String _errorMessage = '';
  final List<int> _recentIds = [];

  String _searchQuery = '';
  String _selectedFilter = 'All';
  Timer? _debounce;

  static const String _storageKey = 'saved_places_data';

  List<PlaceModel> get places => _places;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;
  String get selectedFilter => _selectedFilter;

  List<PlaceModel> get filteredPlaces {
    List<PlaceModel> filtered = _places;

    if (_selectedFilter == 'Favorites') {
      filtered = filtered.where((place) => place.isFavorite).toList();
    } else if (_selectedFilter == 'Recent') {
      filtered = filtered.reversed.toList();
    }

    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((place) =>
          place.title.toLowerCase().contains(_searchQuery.toLowerCase())).toList();
    }

    if (selectedFilter == 'Recent') {
      return _recentIds
          .map((id) => _places.firstWhere((p) => p.id == id))
          .toList();
    }

    return filtered;
  }

  void addToRecent(int placeId) {
    _recentIds.remove(placeId); 
    _recentIds.insert(0, placeId); 
    notifyListeners(); 
  }



  Future<void> fetchAndSetPlaces() async {
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();

    await _loadFromLocal();

    try {
      final freshData = await _apiService.fetchPlaces();
      
      for (var freshPlace in freshData) {
        final existingIndex = _places.indexWhere((p) => p.id == freshPlace.id);
        if (existingIndex != -1) {
          freshPlace.isFavorite = _places[existingIndex].isFavorite;
        }
      }
      
      _places = freshData;
      await _saveToLocal();
    } catch (e) {
      if (_places.isEmpty) {
        _errorMessage = 'NO internet or NO data found';
      }
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> _saveToLocal() async {
    final prefs = await SharedPreferences.getInstance();
    final String encodedData = json.encode(_places.map((p) => p.toJson()).toList());
    await prefs.setString(_storageKey, encodedData);
  }

  Future<void> _loadFromLocal() async {
    final prefs = await SharedPreferences.getInstance();
    final String? savedData = prefs.getString(_storageKey);
    
    if (savedData != null) {
      final List<dynamic> decodedData = json.decode(savedData);
      _places = decodedData.map((item) => PlaceModel.fromJson(item)).toList();
    }
  }

  void toggleFavorite(int id) {
    final index = _places.indexWhere((place) => place.id == id);
    if (index != -1) {
      _places[index].isFavorite = !_places[index].isFavorite;
      _saveToLocal();
      notifyListeners();
    }
  }

  void setSearchQuery(String query) {
    if (_debounce?.isActive ?? false) _debounce!.cancel();
    
    _debounce = Timer(const Duration(milliseconds: 500), () {
      _searchQuery = query;
      notifyListeners();
    });
  }

  void setFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }
}