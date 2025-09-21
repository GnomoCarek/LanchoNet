import 'package:app_lanchonet/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:app_lanchonet/providers/cart_provider.dart';
import 'package:app_lanchonet/data/mock_data.dart';
import 'package:app_lanchonet/models/product_model.dart';
import 'package:intl/intl.dart';

class MenuScreen extends StatelessWidget {
  final String searchQuery;

  const MenuScreen({this.searchQuery = '', super.key});

  @override
  Widget build(BuildContext context) {
    final currencyFormatter =
        NumberFormat.currency(locale: 'pt_BR', symbol: 'R\$');

    final query = searchQuery.trim().toLowerCase();
    final allProducts = mockCategories.expand((c) => c.products).toList();

    return Scaffold(
      appBar: const CustomAppBar(title: 'Cardápio'),
      body: query.isEmpty
          ? _buildByCategory(context, currencyFormatter)
          : _buildSearchResults(context, currencyFormatter, allProducts, query),
    );
  }

  Widget _buildByCategory(
      BuildContext context, NumberFormat currencyFormatter) {
    return ListView.builder(
      itemCount: mockCategories.length,
      itemBuilder: (context, index) {
        final category = mockCategories[index];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Text(
                  category.name,
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              const SizedBox(height: 12),
              SizedBox(
                height: 280,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: category.products.length,
                  itemBuilder: (context, productIndex) {
                    final product = category.products[productIndex];
                    return Padding(
                      padding: EdgeInsets.only(
                        left: productIndex == 0 ? 16.0 : 8.0,
                        right: productIndex == category.products.length - 1
                            ? 16.0
                            : 8.0,
                      ),
                      child: _ProductCard(
                        product: product,
                        currencyFormatter: currencyFormatter,
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildSearchResults(BuildContext context,
      NumberFormat currencyFormatter, List<Product> allProducts, String query) {
    final filtered = allProducts.where((p) {
      final name = p.name.toLowerCase();
      final desc = p.description.toLowerCase();
      return name.contains(query) || desc.contains(query);
    }).toList();

    if (filtered.isEmpty) {
      return Center(child: Text('Nenhum resultado para "$searchQuery".'));
    }

    return ListView.builder(
      padding: const EdgeInsets.all(8),
      itemCount: filtered.length,
      itemBuilder: (ctx, i) {
        final product = filtered[i];
        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: _ProductCard(
              product: product, currencyFormatter: currencyFormatter),
        );
      },
    );
  }
}

class _ProductCard extends StatelessWidget {
  const _ProductCard({
    required this.product,
    required this.currencyFormatter,
  });

  final Product product;
  final NumberFormat currencyFormatter;

  @override
  Widget build(BuildContext context) {
    final cart = Provider.of<CartProvider>(context, listen: false);

    return SizedBox(
      width: 200,
      child: Card(
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12.0),
        ),
        elevation: 4,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 120,
              width: double.infinity,
              child: Image.network(
                product.imageUrl,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return const Center(child: CircularProgressIndicator());
                },
                errorBuilder: (context, error, stackTrace) {
                  return const Center(
                      child: Icon(Icons.broken_image, color: Colors.grey));
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product.name,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 4),
                  Text(
                    product.description,
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey[600],
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        currencyFormatter.format(product.price),
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                          color: Colors.green,
                        ),
                      ),
                      IconButton(
                        icon: const Icon(Icons.add_shopping_cart),
                        onPressed: () {
                          cart.addItem(product);
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('${product.name} adicionado!'),
                              duration: const Duration(seconds: 2),
                              behavior: SnackBarBehavior.floating,
                              action: SnackBarAction(
                                label: 'DESFAZER',
                                onPressed: () {
                                  cart.removeSingleItem(product.id);
                                },
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}