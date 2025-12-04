import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:flutter_typeahead/flutter_typeahead.dart';

import 'package:myapp/providers/weather_provider.dart';
import 'package:myapp/models/weather_model.dart';
import 'package:myapp/models/city_suggestion_model.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primaryColor = Color(0xFF1B2A41); // Dark Blue
    const Color cardColor = Color(0xFF2A3F54); // Slightly lighter blue-grey
    const Color accentColor = Color(0xFFFFD700); // Yellow
    const Color textColor = Color(0xFFF0F0F0); // Light Grey

    final ThemeData appTheme = ThemeData(
      useMaterial3: true,
      primaryColor: primaryColor,
      scaffoldBackgroundColor: primaryColor,
      colorScheme: const ColorScheme(
        brightness: Brightness.dark,
        primary: primaryColor,
        onPrimary: textColor,
        secondary: accentColor,
        onSecondary: Colors.black,
        error: Colors.redAccent,
        onError: Colors.white,
        surface: cardColor,
        onSurface: textColor,
      ),
      textTheme: GoogleFonts.latoTextTheme(ThemeData.dark().textTheme).apply(
        bodyColor: textColor,
        displayColor: textColor,
      ),
      iconTheme: const IconThemeData(color: accentColor),
      cardTheme: CardThemeData(
        elevation: 8,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
        color: cardColor,
      ),
    );

    return ChangeNotifierProvider(
      create: (context) => WeatherProvider(),
      child: MaterialApp(
        title: 'Flutter Weather App',
        theme: appTheme,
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
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                const SizedBox(height: 20),
                // Pass the provider to the search widget
                _buildWeatherSearch(weatherProvider),
                const SizedBox(height: 32.0),
                weatherProvider.isLoading
                    ? const CircularProgressIndicator()
                    : weatherProvider.errorMessage != null
                        ? Text(weatherProvider.errorMessage!,
                            style: const TextStyle(fontSize: 18, color: Colors.redAccent))
                        : weatherProvider.forecast != null
                            ? _buildWeatherDisplay(weatherProvider.forecast!)
                            : const Text('Search for a city to see the weather',
                                style: TextStyle(fontSize: 24)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherSearch(WeatherProvider weatherProvider) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: TypeAheadField<CitySuggestion>(
          // Debounce to prevent excessive API calls
          debounceDuration: const Duration(milliseconds: 500),
          // Controller for the text field
          controller: _cityController,
          // Configuration for the text field's appearance
          builder: (context, controller, focusNode) {
            return TextField(
              controller: controller,
              focusNode: focusNode,
              autofocus: false,
              style: const TextStyle(color: Colors.white),
              decoration: InputDecoration(
                hintText: 'Enter City Name',
                hintStyle: TextStyle(color: Colors.white.withOpacity(0.7)),
                border: InputBorder.none,
                prefixIcon: Icon(Icons.search, color: Theme.of(context).colorScheme.secondary),
              ),
            );
          },
          // Callback to fetch suggestions
          suggestionsCallback: (pattern) async {
            if (pattern.length < 3) {
              return []; // Don't search if the query is too short
            }
            return await weatherProvider.fetchCitySuggestions(pattern);
          },
          // How each suggestion item is built
          itemBuilder: (context, suggestion) {
            return ListTile(
              title: Text(suggestion.displayName, style: const TextStyle(color: Colors.white)),
            );
          },
          // Action when a suggestion is selected
          onSelected: (suggestion) {
            // Fetch weather for the selected city's coordinates
            weatherProvider.fetchWeather(suggestion.lat, suggestion.lon);
            // Clear the text field after selection
            _cityController.clear();
          },
          // REPLACED: SuggestionsBoxDecoration is deprecated.
          // We use decorationBuilder to wrap the suggestions list in a Material widget.
          decorationBuilder: (context, child) {
            return Material(
              type: MaterialType.card,
              elevation: 4,
              color: Theme.of(context).cardTheme.color,
              borderRadius: BorderRadius.circular(15),
              child: child,
            );
          },
          // Widget to show while loading suggestions
          loadingBuilder: (context) => const SizedBox(
            height: 100,
            child: Center(child: CircularProgressIndicator()),
          ),
          // Widget to show when no suggestions are found
          emptyBuilder: (context) => const ListTile(
            title: Text('No cities found.', style: TextStyle(color: Colors.white70)),
          ),
          // Widget to show on error
          errorBuilder: (context, error) => ListTile(
            title: Text('Error: $error', style: const TextStyle(color: Colors.redAccent)),
          ),
        ),
      ),
    );
  }


  Widget _buildWeatherDisplay(ForecastList forecastList) {
    return Column(
      children: [
        _buildCurrentWeather(forecastList),
        const SizedBox(height: 32.0),
        _buildWeatherDetails(forecastList.forecasts.first),
        const SizedBox(height: 32.0),
        Text('Next 24 Hours',
            style: GoogleFonts.lato(
                fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16.0),
        SizedBox(height: 150, child: _buildForecastList(forecastList.forecasts)),
      ],
    );
  }

  Widget _buildCurrentWeather(ForecastList forecastList) {
    final currentForecast = forecastList.forecasts.first;
    return Column(
      children: [
        Text(
          forecastList.city.name,
          style: GoogleFonts.lato(fontSize: 40, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          '${currentForecast.main.temp.round()}°F',
          style: GoogleFonts.lato(fontSize: 72, fontWeight: FontWeight.w300),
        ),
        Text(
          currentForecast.weather.first.description,
          style: GoogleFonts.lato(fontSize: 24, fontStyle: FontStyle.italic),
        ),
        Image.network(
          'https://openweathermap.org/img/wn/${currentForecast.weather.first.icon}@4x.png',
          color: Theme.of(context).colorScheme.secondary, // Yellow accent
          scale: 0.5,
        ),
      ],
    );
  }

  Widget _buildWeatherDetails(Forecast forecast) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        _detailItem('Feels Like', '${forecast.main.feelsLike.round()}°F'),
        _detailItem('Humidity', '${forecast.main.humidity}%'),
        _detailItem('Wind', '${forecast.wind.speed.round()} mph'),
      ],
    );
  }

  Widget _detailItem(String title, String value) {
    return Column(
      children: [
        Text(title, style: GoogleFonts.lato(fontSize: 16, color: Colors.white70)),
        const SizedBox(height: 4),
        Text(value, style: GoogleFonts.lato(fontSize: 20, fontWeight: FontWeight.bold)),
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
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  forecast.dtTxt.split(' ')[1].substring(0, 5),
                  style: GoogleFonts.lato(fontWeight: FontWeight.bold),
                ),
                Image.network(
                  'https://openweathermap.org/img/wn/${forecast.weather.first.icon}@2x.png',
                  height: 50, // Constrain the image height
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