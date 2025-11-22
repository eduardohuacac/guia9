class TaxCalculator {
  static const double igvRate = 0.18;

  double calculateIGV(List<double> prices) {
    double subtotal = 0;

    for (var price in prices) {
      subtotal += price;
    }

    return subtotal * igvRate;
  }
}
