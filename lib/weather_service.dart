import 'dart:convert';
import 'package:http/http.dart' as http;
import 'weather_model.dart';

class WeatherService {
  // Read API key from compile-time environment to avoid checking secrets into source control.
  // Provide the key when running or building with: --dart-define=OPENWEATHER_API_KEY=your_key
  final String apiKey = const String.fromEnvironment(
    'OPENWEATHER_API_KEY',
    defaultValue: '',
  );

  Future<Weather> fetchWeather({String city = 'Pampanga,PH'}) async {
    if (apiKey.isEmpty) {
      throw Exception(
        'OpenWeather API key is not set. Pass it with --dart-define=OPENWEATHER_API_KEY=your_key',
      );
    }
    final url = Uri.parse(
      'https://api.openweathermap.org/data/2.5/weather?q=$city&appid=$apiKey&units=metric',
    );

    final response = await http.get(url);

    if (response.statusCode == 200) {
      return Weather.fromJson(
        jsonDecode(response.body) as Map<String, dynamic>,
      );
    } else {
      // Try to include the API-provided error message (OpenWeather returns JSON like
      // {"cod":"404","message":"city not found"}) to make debugging easier.
      String apiMessage;
      try {
        final decoded = jsonDecode(response.body) as Map<String, dynamic>;
        apiMessage = decoded['message']?.toString() ?? response.body;
      } catch (_) {
        apiMessage = response.body;
      }

      // Provide the city so it's clear what query caused the 404.
      throw Exception(
        'Failed to load weather data: ${response.statusCode} - $apiMessage (query: $city)',
      );
    }
  }
}
