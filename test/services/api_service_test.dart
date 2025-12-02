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
      final expectedUrl = Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&units=imperial&cnt=8&appid=5aa6c40803fbb300fe98c6728bdafce7');

      when(mockClient.get(expectedUrl)).thenAnswer((_) async => http.Response(
          '{"list": [], "city": {"id": 1, "name": "London"}}', 200));

      final result = await apiService.fetchWeather(cityName);

      expect(result, isA<ForecastList>());
      expect(result.city.name, 'London');
    });

    test('fetchWeather throws an exception on failed response', () async {
      const cityName = 'London';
      final expectedUrl = Uri.parse(
          'https://api.openweathermap.org/data/2.5/forecast?q=$cityName&units=imperial&cnt=8&appid=5aa6c40803fbb300fe98c6728bdafce7');

      when(mockClient.get(expectedUrl))
          .thenAnswer((_) async => http.Response('Not Found', 404));

      expect(apiService.fetchWeather(cityName), throwsException);
    });
  });
}
