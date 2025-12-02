import 'package:flutter/material.dart';
import 'package:myapp/api_service.dart';
import 'package:myapp/models/city_suggestion_model.dart';
import 'package:myapp/models/weather_model.dart';

class WeatherProvider with ChangeNotifier {
  final ApiService _apiService;
  ForecastList? _forecast;
  bool _isLoading = false;
  String? _errorMessage;

  WeatherProvider({ApiService? apiService}) : _apiService = apiService ?? ApiService();

  ForecastList? get forecast => _forecast;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchWeather(double lat, double lon) async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      _forecast = await _apiService.fetchWeather(lat, lon);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<List<CitySuggestion>> fetchCitySuggestions(String query) async {
    if (query.isEmpty) {
      return [];
    }

    try {
      return await _apiService.fetchCitySuggestions(query);
    } catch (e) {
      // In a real app, you might want to log this error
      print("Error fetching city suggestions: $e");
      return [];
    }
  }
}
