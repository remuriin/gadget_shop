import 'package:flutter/material.dart';
import '../models/cart.dart';
import '../models/product.dart';

class ShopPage extends StatefulWidget {
  const ShopPage({super.key});

  @override
  State<ShopPage> createState() => _ShopPageState();
}

class _ShopPageState extends State<ShopPage> {
  bool _isGridView = true;
  final Set<String> _favorites = {};
  final Cart _cart = Cart();


  @override
  Widget build(BuildContext context) {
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
