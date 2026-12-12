import 'package:flutter/material.dart';
import '../models/product.dart';
import 'product_card.dart';

class ProductGridView extends StatelessWidget {
  final List<Product> products;
  final bool Function(Product) isFavorite;
  final void Function(Product) onFavoritePressed;
  final void Function(Product) onAddToCart;
  final void Function(Product) onTap;

  const ProductGridView({
    super.key,
    required this.products,
    required this.isFavorite,
    required this.onFavoritePressed,
    required this.onAddToCart,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        int columns = (constraints.maxWidth / 200).floor();
        if (columns < 2) {
          columns = 2;
        }
        if (columns > 6) {
          columns = 6;
        }

        return GridView.builder(
          padding: EdgeInsets.all(20),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: 290,
          ),
          itemCount: products.length,
          itemBuilder: (context, index) {
            final product = products[index];
            return ProductCard(
              product: product,
              isFavorite: isFavorite(product),
              onFavoritePressed: () {
                onFavoritePressed(product);
              },
              onAddToCart: () {
                onAddToCart(product);
              },
              onTap: () {
                onTap(product);
              },
            );
          }
        );
      }
    );
  }
}


