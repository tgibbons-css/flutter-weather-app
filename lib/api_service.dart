import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapp/models/city_suggestion_model.dart';
import 'package:myapp/models/weather_model.dart';

class ApiService {
  static const String _apiKey = '5aa6c40803fbb300fe98c6728bdafce7';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5';

  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<ForecastList> fetchWeather(double lat, double lon) async {
    final response = await _client.get(Uri.parse('$_baseUrl/forecast?lat=$lat&lon=$lon&units=imperial&cnt=8&appid=$_apiKey'));

    if (response.statusCode == 200) {
      return ForecastList.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather');
    }
  }

  Future<List<CitySuggestion>> fetchCitySuggestions(String query) async {
    // UPDATED: Changed http to https to avoid cleartext traffic errors on Android/iOS
    final response = await _client.get(Uri.parse('https://api.openweathermap.org/geo/1.0/direct?q=$query&limit=5&appid=$_apiKey'));

    if (response.statusCode == 200) {
      final List<dynamic> data = json.decode(response.body);
      return data.map((json) => CitySuggestion.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load city suggestions');
    }
  }
}