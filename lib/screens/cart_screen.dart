import 'package:material_ui/material_ui.dart';

import '../models/product.dart';
import '../widgets/shirt_image.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key, required this.cart});

  final List<Product> cart;

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  double get _total => widget.cart.fold(0, (sum, p) => sum + p.price);

  @override
  Widget build(BuildContext context) {
    final cart = widget.cart;
    return Scaffold(
      appBar: AppBar(title: const Text('Cart')),
      body: cart.isEmpty
          ? const Center(child: Text('Your cart is empty'))
          : ListView.separated(
              itemCount: cart.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, index) {
                final product = cart[index];
                return ListTile(
                  leading: SizedBox(
                    width: 56,
                    height: 56,
                    child: ShirtImage(color: product.color, iconSize: 36),
                  ),
                  title: Text(product.name),
                  subtitle: Text('฿${product.price.toStringAsFixed(0)}'),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete_outline),
                    onPressed: () => setState(() => cart.removeAt(index)),
                  ),
                );
              },
            ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Total ฿${_total.toStringAsFixed(0)}',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              FilledButton(
                onPressed: cart.isEmpty ? null : () {},
                style: FilledButton.styleFrom(
                  backgroundColor: const Color(0xFFE60012),
                  shape: const RoundedRectangleBorder(),
                ),
                child: const Text('CHECKOUT'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
