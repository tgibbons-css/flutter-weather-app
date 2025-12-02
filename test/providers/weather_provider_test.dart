import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:myapp/api_service.dart';
import 'package:myapp/models/weather_model.dart';
import 'package:myapp/providers/weather_provider.dart';

import 'weather_provider_test.mocks.dart';

@GenerateMocks([ApiService])
void main() {
  group('WeatherProvider', () {
    late WeatherProvider weatherProvider;
    late MockApiService mockApiService;

    setUp(() {
      mockApiService = MockApiService();
      weatherProvider = WeatherProvider(apiService: mockApiService);
    });

    test('fetchWeather sets forecast on successful fetch', () async {
      const cityName = 'London';
      final forecastList = ForecastList(
        forecasts: [],
        city: City(
          id: 1,
          name: 'London',
          coordinates: Coordinates(lat: 51.5072, lon: -0.1276),
          country: 'GB',
          population: 8982000,
          timezone: 3600,
          sunrise: 1661834187,
          sunset: 1661882792,
        ),
      );

      when(mockApiService.fetchWeather(cityName))
          .thenAnswer((_) async => forecastList);

      await weatherProvider.fetchWeather(cityName);

      expect(weatherProvider.forecast, forecastList);
      expect(weatherProvider.isLoading, false);
      expect(weatherProvider.errorMessage, null);
    });

    test('fetchWeather sets errorMessage on failed fetch', () async {
      const cityName = 'London';
      final exception = Exception('Failed to load weather');

      when(mockApiService.fetchWeather(cityName)).thenThrow(exception);

      await weatherProvider.fetchWeather(cityName);

      expect(weatherProvider.forecast, null);
      expect(weatherProvider.isLoading, false);
      expect(weatherProvider.errorMessage, exception.toString());
    });
  });
}
