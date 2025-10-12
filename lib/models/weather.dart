class Weather {
  final String description;
  final double temperature;
  final int humidity;
  final String cityName;
  final String country;

  Weather({
    required this.description,
    required this.temperature,
    required this.humidity,
    required this.cityName,
    required this.country,
  });

  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      description: json['weather'][0]['description'],
      temperature: json['main']['temp'].toDouble(),
      humidity: json['main']['humidity'],
      cityName: json['name'],
      country: json['sys']['country'],
    );
  }

  // Helper method to get formatted temperature
  String get formattedTemperature => '${temperature.toStringAsFixed(1)}°C';

  // Helper method to get capitalized description
  String get capitalizedDescription => description
      .split(' ')
      .map((word) => word[0].toUpperCase() + word.substring(1))
      .join(' ');
}
