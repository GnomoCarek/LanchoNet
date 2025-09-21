import 'package:app_lanchonet/models/product_model.dart';

class Category {
  final String name;
  final List<Product> products;

  Category({
    required this.name,
    required this.products,
  });
}
