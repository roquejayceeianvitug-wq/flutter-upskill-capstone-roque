import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'weather_provider.dart';

class WeatherPage extends ConsumerWidget {
  const WeatherPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final weatherAsync = ref.watch(weatherProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Pampanga Weather')),
      body: Center(
        child: weatherAsync.when(
          data: (weather) => Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text('Description: ${weather.description}'),
              Text('Temperature: ${weather.temperature}°C'),
            ],
          ),
          loading: () => const CircularProgressIndicator(),
          error: (err, stack) => Text('Error: $err'),
        ),
      ),
    );
  }
}
