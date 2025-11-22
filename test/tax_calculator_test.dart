import 'package:test/test.dart';
import 'package:guia9/tax_calculator.dart';

void main() {
  final calculator = TaxCalculator();

  group('TaxCalculator - IGV calculation', () {
    test('IGV for list [100, 250, 50]', () {
      double igv = calculator.calculateIGV([100.0, 250.0, 50.0]);
      expect(igv, equals(400 * 0.18));
    });

    test('IGV for list [0]', () {
      double igv = calculator.calculateIGV([0]);
      expect(igv, equals(0));
    });

    test('IGV for empty list []', () {
      double igv = calculator.calculateIGV([]);
      expect(igv, equals(0));
    });

    test('IGV for decimals [10.5, 20.3]', () {
      double igv = calculator.calculateIGV([10.5, 20.3]);
      expect(igv, closeTo((30.8 * 0.18), 0.0001));
    });
  });
}
