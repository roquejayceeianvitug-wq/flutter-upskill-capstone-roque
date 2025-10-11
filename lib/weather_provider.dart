import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'weather_model.dart';
import 'weather_service.dart';

final weatherProvider = FutureProvider<Weather>((ref) async {
  return WeatherService().fetchWeather();
});
