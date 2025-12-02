// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'weather_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ForecastList _$ForecastListFromJson(Map<String, dynamic> json) => ForecastList(
  forecasts: (json['list'] as List<dynamic>)
      .map((e) => Forecast.fromJson(e as Map<String, dynamic>))
      .toList(),
  city: City.fromJson(json['city'] as Map<String, dynamic>),
);

Map<String, dynamic> _$ForecastListToJson(ForecastList instance) =>
    <String, dynamic>{'list': instance.forecasts, 'city': instance.city};

Forecast _$ForecastFromJson(Map<String, dynamic> json) => Forecast(
  dt: (json['dt'] as num).toInt(),
  main: MainWeatherData.fromJson(json['main'] as Map<String, dynamic>),
  weather: (json['weather'] as List<dynamic>)
      .map((e) => Weather.fromJson(e as Map<String, dynamic>))
      .toList(),
  clouds: Clouds.fromJson(json['clouds'] as Map<String, dynamic>),
  wind: Wind.fromJson(json['wind'] as Map<String, dynamic>),
  dtTxt: json['dt_txt'] as String,
);

Map<String, dynamic> _$ForecastToJson(Forecast instance) => <String, dynamic>{
  'dt': instance.dt,
  'main': instance.main,
  'weather': instance.weather,
  'clouds': instance.clouds,
  'wind': instance.wind,
  'dt_txt': instance.dtTxt,
};

MainWeatherData _$MainWeatherDataFromJson(Map<String, dynamic> json) =>
    MainWeatherData(
      temp: (json['temp'] as num).toDouble(),
      feelsLike: (json['feels_like'] as num).toDouble(),
      tempMin: (json['temp_min'] as num).toDouble(),
      tempMax: (json['temp_max'] as num).toDouble(),
      pressure: (json['pressure'] as num).toInt(),
      humidity: (json['humidity'] as num).toInt(),
    );

Map<String, dynamic> _$MainWeatherDataToJson(MainWeatherData instance) =>
    <String, dynamic>{
      'temp': instance.temp,
      'feels_like': instance.feelsLike,
      'temp_min': instance.tempMin,
      'temp_max': instance.tempMax,
      'pressure': instance.pressure,
      'humidity': instance.humidity,
    };

Weather _$WeatherFromJson(Map<String, dynamic> json) => Weather(
  id: (json['id'] as num).toInt(),
  main: json['main'] as String,
  description: json['description'] as String,
  icon: json['icon'] as String,
);

Map<String, dynamic> _$WeatherToJson(Weather instance) => <String, dynamic>{
  'id': instance.id,
  'main': instance.main,
  'description': instance.description,
  'icon': instance.icon,
};

Clouds _$CloudsFromJson(Map<String, dynamic> json) =>
    Clouds(all: (json['all'] as num).toInt());

Map<String, dynamic> _$CloudsToJson(Clouds instance) => <String, dynamic>{
  'all': instance.all,
};

Wind _$WindFromJson(Map<String, dynamic> json) => Wind(
  speed: (json['speed'] as num).toDouble(),
  deg: (json['deg'] as num).toInt(),
);

Map<String, dynamic> _$WindToJson(Wind instance) => <String, dynamic>{
  'speed': instance.speed,
  'deg': instance.deg,
};

City _$CityFromJson(Map<String, dynamic> json) => City(
  id: (json['id'] as num).toInt(),
  name: json['name'] as String,
  coordinates: Coordinates.fromJson(json['coord'] as Map<String, dynamic>),
  country: json['country'] as String,
  population: (json['population'] as num).toInt(),
  timezone: (json['timezone'] as num).toInt(),
  sunrise: (json['sunrise'] as num).toInt(),
  sunset: (json['sunset'] as num).toInt(),
);

Map<String, dynamic> _$CityToJson(City instance) => <String, dynamic>{
  'id': instance.id,
  'name': instance.name,
  'coord': instance.coordinates,
  'country': instance.country,
  'population': instance.population,
  'timezone': instance.timezone,
  'sunrise': instance.sunrise,
  'sunset': instance.sunset,
};

Coordinates _$CoordinatesFromJson(Map<String, dynamic> json) => Coordinates(
  lat: (json['lat'] as num).toDouble(),
  lon: (json['lon'] as num).toDouble(),
);

Map<String, dynamic> _$CoordinatesToJson(Coordinates instance) =>
    <String, dynamic>{'lat': instance.lat, 'lon': instance.lon};
