class Weather {
  final String city;
  final double temperature;
  final String description;
  final int humidity;
  final double windSpeed;

  Weather({
    required this.city,
    required this.temperature,
    required this.description,
    required this.humidity,
    required this.windSpeed,
  });

  /// Factory constructor to create a Weather instance from a JSON map.
  factory Weather.fromJson(Map<String, dynamic> json) {
    return Weather(
      // Using null-aware operators to prevent errors if a key is missing.
      city: json['name'] ?? 'Unknown City',
      temperature: (json['main']['temp'] as num?)?.toDouble() ?? 0.0,
      description: json['weather'][0]['description'] ?? 'No description',
      humidity: (json['main']['humidity'] as int?) ?? 0,
      windSpeed: (json['wind']['speed'] as num?)?.toDouble() ?? 0.0,
    );
  }
}