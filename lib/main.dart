import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
          textTheme: GoogleFonts.latoTextTheme(),
        ),
        darkTheme: ThemeData.dark().copyWith(
          textTheme: GoogleFonts.latoTextTheme(ThemeData.dark().textTheme),
        ),
        themeMode: ThemeMode.system,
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

  String _getWeatherBackground(String? description) {
    if (description == null) return 'assets/images/default.jpg';
    if (description.contains('sun') || description.contains('clear')) {
      return 'assets/images/sunny.jpg';
    } else if (description.contains('cloud')) {
      return 'assets/images/cloudy.jpg';
    } else if (description.contains('rain')) {
      return 'assets/images/rainy.jpg';
    } else if (description.contains('snow')) {
      return 'assets/images/snowy.jpg';
    } else {
      return 'assets/images/default.jpg';
    }
  }

  @override
  Widget build(BuildContext context) {
    final weatherProvider = Provider.of<WeatherProvider>(context);

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(''),
      ),
      body: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: AssetImage(_getWeatherBackground(weatherProvider.forecast?.forecasts.first.weather.first.description)),
            fit: BoxFit.cover,
          ),
        ),
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 100),
                _buildWeatherSearch(),
                const SizedBox(height: 32.0),
                weatherProvider.isLoading
                    ? const CircularProgressIndicator()
                    : weatherProvider.errorMessage != null
                        ? Text(weatherProvider.errorMessage!, style: const TextStyle(color: Colors.white, fontSize: 18))
                        : weatherProvider.forecast != null
                            ? _buildWeatherDisplay(weatherProvider.forecast!)
                            : const Text('Search for a city', style: TextStyle(color: Colors.white, fontSize: 24)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildWeatherSearch() {
    return Card(
      elevation: 8,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20.0),
        child: TextField(
          controller: _cityController,
          decoration: const InputDecoration(
            hintText: 'Enter City Name',
            border: InputBorder.none,
            suffixIcon: Icon(Icons.search),
          ),
          onSubmitted: (value) {
            if (_cityController.text.isNotEmpty) {
              Provider.of<WeatherProvider>(context, listen: false).fetchWeather(_cityController.text);
            }
          },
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
        Text('Next 24 Hours', style: GoogleFonts.lato(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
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
          style: GoogleFonts.lato(color: Colors.white, fontSize: 40, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        Text(
          '${currentForecast.main.temp.round()}°F',
          style: GoogleFonts.lato(color: Colors.white, fontSize: 72, fontWeight: FontWeight.w300),
        ),
        Text(
          currentForecast.weather.first.description,
          style: GoogleFonts.lato(color: Colors.white, fontSize: 24, fontStyle: FontStyle.italic),
        ),
        Image.network(
          'https://openweathermap.org/img/wn/${currentForecast.weather.first.icon}@4x.png',
          color: Colors.white,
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
        Text(title, style: GoogleFonts.lato(color: Colors.white70, fontSize: 16)),
        const SizedBox(height: 4),
        Text(value, style: GoogleFonts.lato(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold)),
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
          color: Colors.white.withOpacity(0.2),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(12.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  forecast.dtTxt.split(' ')[1].substring(0, 5),
                  style: GoogleFonts.lato(color: Colors.white, fontWeight: FontWeight.bold),
                ),
                Image.network(
                  'https://openweathermap.org/img/wn/${forecast.weather.first.icon}@2x.png',
                  color: Colors.white,
                ),
                Text('${forecast.main.temp.round()}°F', style: GoogleFonts.lato(color: Colors.white)),
              ],
            ),
          ),
        );
      },
    );
  }
}
