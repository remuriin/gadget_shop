import 'product.dart';

class Cart {
  final List<Product> _items = [];

  void add(Product product) {
    _items.add(product);
  }

  int get itemCount {
    return _items.length;
  }

  double get totalPrice {
    double total = 0;
    for (Product item in _items) {
      total += item.price;
    }
    return total;
  }
}