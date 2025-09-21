import 'package:app_lanchonet/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:app_lanchonet/providers/cart_provider.dart' as ci;
import 'package:app_lanchonet/providers/order_provider.dart';
import 'package:app_lanchonet/screens/order_confirmation_screen.dart';
import 'package:app_lanchonet/models/product_model.dart'; // adicione esta linha

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<ci.CartProvider>(context);
    final currencyFormatter =
        NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final serviceFee =
        cart.totalAmount * 0.1; // Taxa de serviço simulada de 10%
    final total = cart.totalAmount + serviceFee;

    return Scaffold(
      appBar: const CustomAppBar(title: 'Meu Carrinho'),
      body: cart.itemCount == 0
          ? _buildEmptyCart()
          : Column(
              children: [
                Expanded(
                  child: ListView.builder(
                    itemCount: cart.items.length,
                    itemBuilder: (ctx, i) => _CartItemTile(
                      item: cart.items.values.toList()[i],
                      productId: cart.items.keys.toList()[i],
                    ),
                  ),
                ),
                _buildSummary(
                    cart.totalAmount, serviceFee, total, currencyFormatter),
              ],
            ),
      bottomNavigationBar: cart.itemCount == 0
          ? null
          : _buildCheckoutButton(context, cart, total),
    );
  }

  Widget _buildEmptyCart() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.shopping_cart_outlined,
              size: 80, color: Colors.grey),
          const SizedBox(height: 16),
          const Text('Seu carrinho está vazio.',
              style: TextStyle(fontSize: 18, color: Colors.grey)),
        ],
      ),
    );
  }

  Widget _buildSummary(double subtotal, double serviceFee, double total,
      NumberFormat formatter) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        children: [
          _buildSummaryRow('Subtotal', formatter.format(subtotal)),
          const SizedBox(height: 8),
          _buildSummaryRow('Taxa de Serviço', formatter.format(serviceFee)),
          const Divider(height: 24, thickness: 1),
          _buildSummaryRow('Total', formatter.format(total), isTotal: true),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String title, String amount, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: isTotal ? 18 : 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
            color: isTotal ? Colors.black : Colors.grey[700],
          ),
        ),
        Text(
          amount,
          style: TextStyle(
            fontSize: isTotal ? 18 : 16,
            fontWeight: isTotal ? FontWeight.bold : FontWeight.normal,
          ),
        ),
      ],
    );
  }

  Widget _buildCheckoutButton(
      BuildContext context, ci.CartProvider cart, double total) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          padding: const EdgeInsets.symmetric(vertical: 16),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        onPressed: () {
          final itemNames = cart.items.values.map((it) => it.name).toList();

          Provider.of<OrderProvider>(context, listen: false).addOrder(
            cart.items.values.toList(),
            total,
          );
          cart.clear();
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(
                builder: (context) =>
                    OrderConfirmationScreen(items: itemNames)),
          );
        },
        child: const Text('Finalizar Pedido', style: TextStyle(fontSize: 18)),
      ),
    );
  }
}

class _CartItemTile extends StatelessWidget {
  final ci.CartItem item;
  final String productId;

  const _CartItemTile({required this.item, required this.productId});

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<ci.CartProvider>(context, listen: false);
    final currencyFormatter =
        NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    return Dismissible(
      key: ValueKey(item.id),
      direction: DismissDirection.endToStart,
      onDismissed: (direction) {
        cart.removeItem(productId);
      },
      background: Container(
        color: Theme.of(context).colorScheme.error,
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
        child: const Icon(Icons.delete, color: Colors.white, size: 30),
      ),
      child: Card(
        margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: ListTile(
            leading: ClipRRect(
              borderRadius: BorderRadius.circular(8.0),
              child: Image.network(
                item.imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                      child: Icon(
                    Icons.broken_image,
                    color: Colors.grey,
                    size: 40,
                  ));
                },
              ),
            ),
            title: Text(item.name,
                style: const TextStyle(fontWeight: FontWeight.bold)),
            subtitle: Text(
                'Total: ${currencyFormatter.format(item.price * item.quantity)}'),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                    icon: const Icon(Icons.remove),
                    onPressed: () => cart.removeSingleItem(productId)),
                Text('${item.quantity}'),
                IconButton(
                    icon: const Icon(Icons.add),
                    onPressed: () {
                      cart.addItem(Product(
                        id: productId,
                        name: item.name,
                        description: '',
                        price: item.price,
                        imageUrl: item.imageUrl,
                      ));
                    }),
              ],
            ),
          ),
        ),
      ),
    );
  }
}