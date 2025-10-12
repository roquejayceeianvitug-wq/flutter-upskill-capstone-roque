import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../models/weather.dart';

// OpenWeather API key provided by user
const apiKey = '78d8105b1b586628e6eb46f09f19bc6c';
const city = 'San Fernando,Pampanga'; // More specific location
const url =
    'https://api.openweathermap.org/data/2.5/weather?q=$city,PH&appid=$apiKey&units=metric';

// Provider to fetch current weather for Pampanga
final weatherProvider = FutureProvider<Weather>((ref) async {
  try {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      final jsonData = jsonDecode(response.body);
      return Weather.fromJson(jsonData);
    } else {
      throw Exception('Failed to load weather data: ${response.statusCode}');
    }
  } catch (e) {
    throw Exception('Network error: $e');
  }
});

// Provider for multiple cities in Pampanga (optional enhancement)
final citiesWeatherProvider = FutureProvider<List<Weather>>((ref) async {
  const cities = [
    'San Fernando,Pampanga',
    'Angeles,Pampanga',
    'Mabalacat,Pampanga'
  ];

  List<Weather> weatherList = [];

  for (String cityName in cities) {
    try {
      final cityUrl =
          'https://api.openweathermap.org/data/2.5/weather?q=$cityName,PH&appid=$apiKey&units=metric';
      final response = await http.get(Uri.parse(cityUrl));

      if (response.statusCode == 200) {
        final jsonData = jsonDecode(response.body);
        weatherList.add(Weather.fromJson(jsonData));
      }
    } catch (e) {
      // Continue with other cities if one fails
      continue;
    }
  }

  if (weatherList.isEmpty) {
    throw Exception('Failed to load weather data for any city');
  }

  return weatherList;
});
