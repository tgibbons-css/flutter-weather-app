import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:myapp/api_service.dart';
import 'package:myapp/models/weather_model.dart';

import 'api_service_test.mocks.dart';

@GenerateMocks([http.Client])
void main() {
  group('ApiService', () {
    late ApiService apiService;
    late MockClient mockClient;

    setUp(() {
      mockClient = MockClient();
      apiService = ApiService(client: mockClient);
    });

    test('fetchWeather returns a ForecastList on successful response', () async {
      const cityName = 'London';
      final expectedUrl = Uri.parse('https://api.openweathermap.org/data/2.5/forecast?q=$cityName&units=imperial&cnt=8&appid=5aa6c40803fbb300fe98c6728bdafce7');

      when(mockClient.get(expectedUrl)).thenAnswer((_) async => http.Response('''
          {
            "list": [
              {
                "dt": 1661871600,
                "main": {
                  "temp": 296.76,
                  "feels_like": 296.98,
                  "temp_min": 296.76,
                  "temp_max": 297.87,
                  "pressure": 1015,
                  "sea_level": 1015,
                  "grnd_level": 933,
                  "humidity": 69,
                  "temp_kf": -1.11
                },
                "weather": [
                  {
                    "id": 500,
                    "main": "Rain",
                    "description": "light rain",
                    "icon": "10d"
                  }
                ],
                "clouds": {
                  "all": 100
                },
                "wind": {
                  "speed": 0.62,
                  "deg": 349,
                  "gust": 1.18
                },
                "visibility": 10000,
                "pop": 0.32,
                "rain": {
                  "3h": 0.29
                },
                "sys": {
                  "pod": "d"
                },
                "dt_txt": "2022-08-30 15:00:00"
              }
            ],
            "city": {
              "id": 2643743,
              "name": "London",
              "coord": {
                "lat": 51.5073,
                "lon": -0.1277
              },
              "country": "GB",
              "population": 1000000,
              "timezone": 3600,
              "sunrise": 1661834187,
              "sunset": 1661882792
            }
          }
        ''', 200));

      final result = await apiService.fetchWeather(cityName);

      expect(result, isA<ForecastList>());
      expect(result.city.name, 'London');
    });

    test('fetchWeather throws an exception on failed response', () async {
      const cityName = 'London';
       final expectedUrl = Uri.parse('https://api.openweathermap.org/data/2.5/forecast?q=$cityName&units=imperial&cnt=8&appid=5aa6c40803fbb300fe98c6728bdafce7');

      when(mockClient.get(expectedUrl))
          .thenAnswer((_) async => http.Response('Not Found', 404));

      expect(apiService.fetchWeather(cityName), throwsException);
    });
  });
}
