import 'package:flutter/material.dart';

class CartButton extends StatelessWidget {
  final int itemCount;
  final void Function() onPressed;

  const CartButton({
    super.key,
    required this.itemCount,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
      tooltip: 'Cart, $itemCount items',
      onPressed: onPressed,
      icon: Badge(
        isLabelVisible: itemCount > 0,
        label: Text('$itemCount'),
        child: const Icon(Icons.shopping_cart_outlined),
      ),
    );
  }
}
