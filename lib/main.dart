import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:myapp/providers/weather_provider.dart';
import 'package:myapp/models/weather_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => WeatherProvider(),
      child: MaterialApp(
        title: 'Flutter Weather App',
        theme: ThemeData(
          primarySwatch: Colors.blue,
          visualDensity: VisualDensity.adaptivePlatformDensity,
        ),
        home: const WeatherHomePage(),
      ),
    );
  }
}

class WeatherHomePage extends StatefulWidget {
  const WeatherHomePage({super.key});

  @override
  _WeatherHomePageState createState() => _WeatherHomePageState();
}

class _WeatherHomePageState extends State<WeatherHomePage> {
  final TextEditingController _cityController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Weather App'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _cityController,
              decoration: const InputDecoration(
                labelText: 'Enter City Name',
                suffixIcon: Icon(Icons.search)
              ),
              onSubmitted: (value) {
                if (_cityController.text.isNotEmpty) {
                  weatherProvider.fetchWeather(_cityController.text);
                }
              },
            ),
            const SizedBox(height: 16.0),
            ElevatedButton(
              onPressed: () {
                if (_cityController.text.isNotEmpty) {
                  weatherProvider.fetchWeather(_cityController.text);
                }
              },
              child: const Text('Get Weather'),
            ),
            const SizedBox(height: 16.0),
            weatherProvider.isLoading
                ? const CircularProgressIndicator()
                : weatherProvider.errorMessage != null
                    ? Text(weatherProvider.errorMessage!)
                    : weatherProvider.forecast != null
                        ? Expanded(
                            child: Column(
                              children: [
                                _buildCurrentWeather(weatherProvider.forecast!),
                                const SizedBox(height: 16.0),
                                Text('Next 24 Hours', style: Theme.of(context).textTheme.titleLarge),
                                SizedBox(height: 120, child: _buildForecastList(weatherProvider.forecast!.forecasts)),
                              ],
                            ),
                          )
                        : const Text('Search for a city to get the weather forecast.'),
          ],
        ),
      ),
    );
  }

  Widget _buildCurrentWeather(ForecastList forecastList) {
    final currentForecast = forecastList.forecasts.first;
    return Column(
      children: [
        Text(
          forecastList.city.name,
          style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
        ),
        Text(
          '${currentForecast.main.temp.round()}°F',
          style: const TextStyle(fontSize: 56, fontWeight: FontWeight.bold),
        ),
        Text(
          currentForecast.weather.first.description,
          style: const TextStyle(fontSize: 20, fontStyle: FontStyle.italic),
        ),
        Image.network(
          'https://openweathermap.org/img/wn/${currentForecast.weather.first.icon}@2x.png',
        ),
      ],
    );
  }

  Widget _buildForecastList(List<Forecast> forecasts) {
    return ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: forecasts.length,
        itemBuilder: (context, index) {
          final forecast = forecasts[index];
          return Card(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    forecast.dtTxt.split(' ')[1].substring(0, 5), // Display time
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  Image.network(
                    'https://openweathermap.org/img/wn/${forecast.weather.first.icon}.png',
                  ),
                  Text('${forecast.main.temp.round()}°F'),
                ],
              ),
            ),
          );
        },
      );
  }
}
