import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';

// This import will now succeed because you created the file in Step 1.
import 'package:weather_app/models/weather_model.dart';

void main() {
  group('Weather.fromJson', () {
    test('should correctly parse a realistic OpenWeatherMap JSON for Manila', () {
      // 1. ARRANGE: Define the test data.
      const String manilaJsonString = '''
      {
        "coord": { "lon": 120.9822, "lat": 14.5947 },
        "weather": [
          { "id": 803, "main": "Clouds", "description": "broken clouds", "icon": "04n" }
        ],
        "base": "stations",
        "main": {
          "temp": 28.55,
          "feels_like": 32.5,
          "temp_min": 27.76,
          "temp_max": 29.41,
          "pressure": 1010,
          "humidity": 84
        },
        "visibility": 10000,
        "wind": { "speed": 2.57, "deg": 110 },
        "clouds": { "all": 75 },
        "dt": 1673559995,
        "sys": { "type": 1, "id": 8160, "country": "PH", "sunrise": 1673562153, "sunset": 1673602934 },
        "timezone": 28800,
        "id": 1701668,
        "name": "Manila",
        "cod": 200
      }
      ''';

      // 2. ACT: Perform the action to be tested.
      final Map<String, dynamic> jsonMap = json.decode(manilaJsonString);
      final weatherModel = Weather.fromJson(jsonMap); // This line will no longer cause an error.

      // 3. ASSERT: Verify the outcome.
      expect(weatherModel.city, 'Manila');
      expect(weatherModel.temperature, 28.55);
      expect(weatherModel.description, 'broken clouds');
      expect(weatherModel.humidity, 84);
      expect(weatherModel.windSpeed, 2.57);
    });
  });
}
