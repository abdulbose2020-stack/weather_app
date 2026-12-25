import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:weather_app/main.dart';
import 'package:weather_app/models/weather_model.dart';

void main() {
  setUp(() {
    dotenv.testLoad(fileInput: 'WEATHER_API_KEY=test-key');
  });

  group('WeatherModel.fromJson', () {
    test('parses weather details from an API response', () {
      final weather = WeatherModel.fromJson({
        'name': 'Bauchi',
        'main': {
          'temp': 31,
          'feels_like': 34.5,
          'humidity': 62,
        },
        'wind': {'speed': 3.2},
        'weather': [
          {'description': 'scattered clouds'},
        ],
      });

      expect(weather.cityName, 'Bauchi');
      expect(weather.temperature, 31.0);
      expect(weather.feelsLike, 34.5);
      expect(weather.humidity, 62);
      expect(weather.windSpeed, 3.2);
      expect(weather.description, 'scattered clouds');
    });

    test('accepts integer and decimal numeric values', () {
      final weather = WeatherModel.fromJson({
        'name': 'Lagos',
        'main': {
          'temp': 29.0,
          'feels_like': 32,
          'humidity': 70,
        },
        'wind': {'speed': 4},
        'weather': [
          {'description': 'light rain'},
        ],
      });

      expect(weather.temperature, 29.0);
      expect(weather.feelsLike, 32.0);
      expect(weather.windSpeed, 4.0);
    });

    test('rejects a response missing required weather data', () {
      expect(
        () => WeatherModel.fromJson({
          'name': 'Bauchi',
          'main': {'temp': 31},
        }),
        throwsA(anything),
      );
    });
  });

  testWidgets('shows the initial weather search screen', (tester) async {
    await tester.pumpWidget(const WeatherApp());

    expect(find.text('Weather App'), findsOneWidget);
    expect(find.text('Check the Weather'), findsOneWidget);
    expect(find.text('Enter city name'), findsOneWidget);
    expect(find.text('Search Weather'), findsOneWidget);
    expect(find.byType(WeatherHomePage), findsOneWidget);
  });
}
