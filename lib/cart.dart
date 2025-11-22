class Cart {
  final List<String> _products = [];

  void addProduct(String product) {
    _products.add(product);
  }

  void removeProduct(String product) {
    _products.remove(product);
  }

  int getItemCount() {
    return _products.length;
  }

  List<String> get products => List.unmodifiable(_products);
}
