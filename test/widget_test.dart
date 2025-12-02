import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:myapp/main.dart';
import 'package:myapp/providers/weather_provider.dart';
import 'package:provider/provider.dart';
import 'package:myapp/api_service.dart';
import 'package:http/http.dart' as http;

import 'helpers/pump_app.dart';

void main() {
  testWidgets('Weather App initial UI test', (WidgetTester tester) async {
    await tester.pumpApp(const WeatherHomePage());

    // Verify that the search bar is displayed.
    expect(find.byType(TextField), findsOneWidget);
    expect(find.text('Enter City Name'), findsOneWidget);

    // Verify that the initial placeholder text is displayed.
    expect(find.text('Search for a city'), findsOneWidget);
  });
}
