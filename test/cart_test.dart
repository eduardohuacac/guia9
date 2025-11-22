import 'package:test/test.dart';
import 'package:guia9/cart.dart';

void main() {
  group("Cart Tests", () {
    late Cart cart;

    setUp(() {
      cart = Cart();
    });

    test("Agregar productos", () {
      cart.addProduct("Laptop");
      cart.addProduct("Mouse");

      expect(cart.getItemCount(), equals(2));
      expect(cart.products.contains("Laptop"), true);
      expect(cart.products.contains("Mouse"), true);
    });

    test("Eliminar productos", () {
      cart.addProduct("Laptop");
      cart.addProduct("Mouse");
      cart.removeProduct("Laptop");

      expect(cart.getItemCount(), equals(1));
      expect(cart.products.contains("Laptop"), false);
    });

    test("Conteo total de productos", () {
      cart.addProduct("Laptop");
      cart.addProduct("Mouse");
      cart.addProduct("Teclado");

      expect(cart.getItemCount(), equals(3));
    });
  });
}
