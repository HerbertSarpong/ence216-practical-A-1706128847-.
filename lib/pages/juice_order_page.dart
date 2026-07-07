import 'package:flutter/material.dart';

import '../models/drink.dart';
import '../widgets/quantity_selector.dart';

class JuiceOrderPage extends StatefulWidget {
  const JuiceOrderPage({super.key});

  @override
  State<JuiceOrderPage> createState() => _JuiceOrderPageState();
}

class _JuiceOrderPageState extends State<JuiceOrderPage> {
  final Map<int, int> quantities = {};

  @override
  void initState() {
    super.initState();
    debugPrint("initState called");
  }

  @override
  void dispose() {
    debugPrint("dispose called");
    super.dispose();
  }

  double get total {
    double sum = 0;

    quantities.forEach((index, qty) {
      sum += drinks[index].price * qty;
    });

    return sum;
  }

  void changeQuantity(int index, int value) {
    setState(() {
      final next = (quantities[index] ?? 0) + value;

      if (next <= 0) {
        quantities.remove(index);
      } else {
        quantities[index] = next;
      }
    });
  }

  Future<void> clearOrder() async {
    final answer = await showDialog<bool>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text("Clear Order"),
          content: const Text("Do you want to remove every drink?"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context, false);
              },
              child: const Text("Cancel"),
            ),
            FilledButton(
              onPressed: () {
                Navigator.pop(context, true);
              },
              child: const Text("Clear"),
            ),
          ],
        );
      },
    );

    if (answer == true && mounted) {
      setState(() {
        quantities.clear();
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Order successfully cleared")),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Smart Juice Bar"),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete),
            onPressed: quantities.isEmpty ? null : clearOrder,
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: drinks.length,
        itemBuilder: (context, index) {
          final drink = drinks[index];
          final qty = quantities[index] ?? 0;

          return ListTile(
            title: Text(drink.name),
            subtitle: Text("GHS ${drink.price.toStringAsFixed(2)}"),
            trailing: QuantitySelector(
              quantity: qty,
              onAdd: () => changeQuantity(index, 1),
              onRemove: qty == 0 ? null : () => changeQuantity(index, -1),
            ),
          );
        },
      ),
      bottomNavigationBar: BottomAppBar(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                "TOTAL",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                "GHS ${total.toStringAsFixed(2)}",
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
