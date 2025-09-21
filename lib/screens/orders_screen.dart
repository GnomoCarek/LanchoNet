import 'package:app_lanchonet/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:app_lanchonet/providers/order_provider.dart' as op;

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderData = Provider.of<op.OrderProvider>(context);

    return Scaffold(
      appBar: const CustomAppBar(title: 'Meus Pedidos'),
      body: orderData.orders.isEmpty
          ? const Center(
              child: Text(
                'Você ainda não fez nenhum pedido.',
                style: TextStyle(fontSize: 18, color: Colors.grey),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: orderData.orders.length,
              itemBuilder: (context, index) {
                return _OrderCard(order: orderData.orders[index]);
              },
            ),
    );
  }
}

class _OrderCard extends StatelessWidget {
  final op.OrderItem order;

  const _OrderCard({required this.order});

  @override
  Widget build(BuildContext context) {
    final currencyFormatter =
        NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');
    final dateFormatter = DateFormat('dd/MM/yyyy HH:mm');

    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 8.0),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Pedido Realizado',
                    style:
                        TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                Text(dateFormatter.format(order.dateTime),
                    style: TextStyle(color: Colors.grey[600], fontSize: 14)),
              ],
            ),
            const Divider(height: 20),
            ExpansionTile(
              title: const Text('Ver itens do pedido',
                  style: TextStyle(fontSize: 14)),
              children: order.products
                  .map((prod) => ListTile(
                        title: Text(prod.name),
                        trailing: Text(
                            '${prod.quantity}x ${currencyFormatter.format(prod.price)}'),
                      ))
                  .toList(),
            ),
            const Divider(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text('Total: ${currencyFormatter.format(order.amount)}',
                    style: const TextStyle(
                        fontWeight: FontWeight.bold, fontSize: 16)),
                ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                          content:
                              Text('Esta função ainda não foi implementada.')),
                    );
                  },
                  child: const Text('Pedir Novamente'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
