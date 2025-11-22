import 'package:flutter/material.dart';
import 'package:guia9/temperature_converter.dart';
import 'package:guia9/tax_calculator.dart';
import 'package:guia9/cart.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeController(),
    );
  }
}

class HomeController extends StatefulWidget {
  const HomeController({super.key});

  @override
  State<HomeController> createState() => _HomeControllerState();
}

class _HomeControllerState extends State<HomeController> {
  int index = 0;

  final List<Widget> screens = [
    const TemperatureScreen(),
    const TaxScreen(),
    const CartScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[index],

      bottomNavigationBar: BottomNavigationBar(
        currentIndex: index,
        onTap: (value) => setState(() => index = value),
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.thermostat),
            label: "Temperatura",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.attach_money),
            label: "Impuestos",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.shopping_cart),
            label: "Carrito",
          ),
        ],
      ),
    );
  }
}

class TemperatureScreen extends StatefulWidget {
  const TemperatureScreen({super.key});

  @override
  State<TemperatureScreen> createState() => _TemperatureScreenState();
}

class _TemperatureScreenState extends State<TemperatureScreen> {
  final celsiusController = TextEditingController();
  final fahrenheitController = TextEditingController();
  final converter = TemperatureConverter();

  String result = "";

  void convertFromCelsius() {
    final value = double.tryParse(celsiusController.text);
    if (value == null) {
      setState(() => result = "Ingresa un número válido en °C");
      return;
    }
    double fahrenheit = converter.celsiusToFahrenheit(value);
    setState(() {
      result = "$value °C = ${fahrenheit.toStringAsFixed(2)} °F";
    });
  }

  void convertFromFahrenheit() {
    final value = double.tryParse(fahrenheitController.text);
    if (value == null) {
      setState(() => result = "Ingresa un número válido en °F");
      return;
    }
    double celsius = converter.fahrenheitToCelsius(value);
    setState(() {
      result = "$value °F = ${celsius.toStringAsFixed(2)} °C";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Temperature Converter")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: celsiusController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Celsius (°C)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: convertFromCelsius,
              child: const Text("Convertir a Fahrenheit"),
            ),

            const SizedBox(height: 30),

            TextField(
              controller: fahrenheitController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: "Fahrenheit (°F)",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: convertFromFahrenheit,
              child: const Text("Convertir a Celsius"),
            ),

            const SizedBox(height: 40),

            Text(
              result,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class TaxScreen extends StatefulWidget {
  const TaxScreen({super.key});

  @override
  State<TaxScreen> createState() => _TaxScreenState();
}

class _TaxScreenState extends State<TaxScreen> {
  final pricesController = TextEditingController();
  final calculator = TaxCalculator();

  String result = "";

  void calculateIGV() {
    try {
      List<double> prices = pricesController.text
          .split(',')
          .map((e) => double.parse(e.trim()))
          .toList();

      double igv = calculator.calculateIGV(prices);

      setState(() {
        result = "IGV Total: S/ ${igv.toStringAsFixed(2)}";
      });
    } catch (e) {
      setState(() {
        result =
            "Error: Ingresa números separados por comas.\nEj: 100, 250.5, 50";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Tax Calculator - IGV")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Text(
              "Ingresa precios separados por comas:",
              style: TextStyle(fontSize: 18),
            ),
            const SizedBox(height: 15),
            TextField(
              controller: pricesController,
              decoration: const InputDecoration(
                labelText: "Ejemplo: 100, 250.5, 50",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: calculateIGV,
              child: const Text("Calcular IGV (18%)"),
            ),
            const SizedBox(height: 30),
            Text(
              result,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final cart = Cart();
  final productController = TextEditingController();

  void addProduct() {
    final text = productController.text.trim();
    if (text.isEmpty) return;

    setState(() {
      cart.addProduct(text);
      productController.clear();
    });
  }

  void removeProduct(String product) {
    setState(() {
      cart.removeProduct(product);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Carrito de Compras")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: productController,
              decoration: const InputDecoration(
                labelText: "Producto",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: addProduct,
              child: const Text("Agregar al Carrito"),
            ),
            const SizedBox(height: 20),

            Text(
              "Productos en el carrito: ${cart.getItemCount()}",
              style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            Expanded(
              child: ListView.builder(
                itemCount: cart.products.length,
                itemBuilder: (context, index) {
                  final product = cart.products[index];
                  return ListTile(
                    title: Text(product),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => removeProduct(product),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
