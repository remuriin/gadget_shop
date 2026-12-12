import 'package:flutter/material.dart';
import '../data/products_data.dart';
import '../models/cart.dart';
import '../models/product.dart';
import '../utils/formatters.dart';
import '../widgets/cart_button.dart';
import '../widgets/product_grid_view.dart';
import '../widgets/product_list_view.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  bool _isGridView = true;
  final Set<String> _favorites = {};
  final Cart _cart = Cart();

  bool _isFavorite(Product product) {
    return _favorites.contains(product.id);
  }

  void _toggleFavorite(Product product) {
    setState(() {
      if (_favorites.contains(product.id)) {
        _favorites.remove(product.id);
      } else {
        _favorites.add(product.id);
      }
    });
  }

  void _toggleViewMode() {
    setState(() {
      _isGridView = !_isGridView;
    });
  }

  void _addToCart(Product product) {
    setState(() {
      _cart.add(product);
    });
    _showMessage('Added ${product.name} to cart');
  }

  void _showDetails(Product product) {
    String price = formatPrice(product.price);
    _showMessage('${product.name}: $price');
  }

  void _showCartSummary() {
    String total = formatPrice(_cart.totalPrice);
    _showMessage('Cart ${_cart.itemCount} items, total $total');
  }

  void _showMessage(String text) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context) {
    IconData toggleIcon;
    String toggleToolTip;
    if (_isGridView) {
      toggleIcon = Icons.view_list;
      toggleToolTip = 'Show as list';
    } else {
      toggleIcon = Icons.grid_view;
      toggleToolTip = 'Show as grid';
    }

    Widget body;
    if (_isGridView) {
      body = ProductGridView(
        products: productsData,
        isFavorite: _isFavorite,
        onFavoritePressed: _toggleFavorite,
        onAddToCart: _addToCart,
        onTap: _showDetails,
      );
    } else {
      body = ProductListView(
        products: productsData,
        isFavorite: _isFavorite,
        onFavoritePressed: _toggleFavorite,
        onAddToCart: _addToCart,
        onTap: _showDetails,
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Gadget Shop'),
        actions: [
          IconButton(
            icon: Icon(toggleIcon),
            tooltip: toggleToolTip,
            onPressed: _toggleViewMode,
          ),
          CartButton(
              itemCount: _cart.itemCount,
              onPressed: _showCartSummary,
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: body,
    );
  }
}
