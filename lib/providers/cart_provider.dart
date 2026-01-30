import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  final Map<String, int> _items = {};

  final Map<String, Product> _products = {};


  Map<String, int> get items => {..._items};

  int get itemCount => _items.length;

  int get totalItemsCount {
    int total = 0;
    _items.forEach((key, quantity) {
      total += quantity;
    });
    return total;
  }

  double get totalPrice {
    double total = 0.0;
    _items.forEach((productId, quantity) {
      if (_products.containsKey(productId)) {
        total += _products[productId]!.price * quantity;
      }
    });
    return total;
  }

  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id] = _items[product.id]! + 1;
    } else {
      _items[product.id] = 1;
      _products[product.id] = product;
    }
    notifyListeners();
  }

  void removeItem(String productId) {
    _items.remove(productId);
    _products.remove(productId);
    notifyListeners();
  }

  void incrementQuantity(String productId) {
    if (_items.containsKey(productId)) {
      _items[productId] = _items[productId]! + 1;
      notifyListeners();
    }
  }


  void decrementQuantity(String productId) {
    if (_items.containsKey(productId) && _items[productId]! > 1) {
      _items[productId] = _items[productId]! - 1;
      notifyListeners();
    }
  }

  int getQuantity(String productId) {
    return _items[productId] ?? 0;
  }


  bool isInCart(String productId) {
    return _items.containsKey(productId);
  }


  Product? getProduct(String productId) {
    return _products[productId];
  }


  List<Product> get cartProducts {
    return _items.keys
        .map((productId) => _products[productId])
        .where((product) => product != null)
        .cast<Product>()
        .toList();
  }


  void clear() {
    _items.clear();
    _products.clear();
    notifyListeners();
  }
}