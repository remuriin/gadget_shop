import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_card.dart';

class ProductListView extends StatelessWidget {
  final List<Product> products;
  final bool Function(Product) isFavorite;
  final void Function(Product) onFavoritePressed;
  final void Function(Product) onAddToCart;
  final void Function(Product) onTap;

  const ProductListView({
    super.key,
    required this.products,
    required this.isFavorite,
    required this.onFavoritePressed,
    required this.onAddToCart,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
