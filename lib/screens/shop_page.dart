import 'package:flutter/material.dart';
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

  void _showMessage(String text) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(SnackBar(content: Text(text)));
  }

  @override
  Widget build(BuildContext context)

    // Widget body;
    // if (_isGridView) {
      //body = ProductGridView()
    // } else {
      //body = ProductListView()
    // }

    return Scaffold(
      appBar: AppBar(
        title: Text('Gadget Shop'),
        actions: [

        ]
      ),
      body: ,
    );
  }
}
