import 'package:test/test.dart';
import 'package:guia9/temperature_converter.dart';

void main() {
  group('TemperatureConverter - Celsius a Fahrenheit', () {
    final converter = TemperatureConverter();

    test('0°C → 32°F', () {
      expect(converter.celsiusToFahrenheit(0), equals(32));
    });

    test('100°C → 212°F', () {
      expect(converter.celsiusToFahrenheit(100), equals(212));
    });

    test('-40°C → -40°F', () {
      expect(converter.celsiusToFahrenheit(-40), equals(-40));
    });
  });

  group('TemperatureConverter - Fahrenheit a Celsius', () {
    final converter = TemperatureConverter();

    test('32°F → 0°C', () {
      expect(converter.fahrenheitToCelsius(32), equals(0));
    });

    test('212°F → 100°C', () {
      expect(converter.fahrenheitToCelsius(212), equals(100));
    });

    test('-40°F → -40°C', () {
      expect(converter.fahrenheitToCelsius(-40), equals(-40));
    });
  });
}
