import 'package:flutter/material.dart';
import '../models/product.dart';
import '../utils/formatters.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool isFavorite;

  const ProductCard({
    super.key,
    required this.product,
    required this.isFavorite,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final primaryColor = Theme.of(context).colorScheme.primary;

    IconData heartIcon = Icons.favorite_border;
    Color heartColor = Colors.grey;
    String heartTooltip = 'Add to wishlist';
    if (isFavorite) {
      heartIcon = Icons.favorite;
      heartColor = Colors.red;
      heartTooltip = 'Remove from wishlist';
    }

    return Card(
      child: Column(
        children: [
          Text(product.name),
          Text(product.description),
          Text(formatPrice(product.price)),
          IconButton(
            icon: Icon(isFavorite ? Icons.favorite : Icons.favorite_border),
            onPressed: ,
          )
        ],
      ),
    );
  }
}
