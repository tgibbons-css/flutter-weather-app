import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:myapp/providers/weather_provider.dart';
import 'package:myapp/api_service.dart';
import 'package:http/http.dart' as http;

extension PumpApp on WidgetTester {
  Future<void> pumpApp(
    Widget widget,
  ) {
    final apiService = ApiService(client: http.Client());

    return pumpWidget(
      MaterialApp(
        home: ChangeNotifierProvider(
          create: (context) => WeatherProvider(apiService: apiService),
          child: widget,
        ),
      ),
    );
  }
}
