import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:myapp/models/weather_model.dart';

class ApiService {
  static const String _apiKey = '5aa6c40803fbb300fe98c6728bdafce7';
  static const String _baseUrl = 'https://api.openweathermap.org/data/2.5/forecast';

  final http.Client _client;

  ApiService({http.Client? client}) : _client = client ?? http.Client();

  Future<ForecastList> fetchWeather(String cityName) async {
    final response = await _client.get(Uri.parse('$_baseUrl?q=$cityName&units=imperial&cnt=8&appid=$_apiKey'));

    if (response.statusCode == 200) {
      return ForecastList.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load weather');
    }
  }
}
