import 'package:flutter/foundation.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  // Map to store cart items (productId -> quantity)
  final Map<String, int> _items = {};

  // List to store full product details
  final Map<String, Product> _products = {};

  // Getters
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

  // Add item to cart
  void addItem(Product product) {
    if (_items.containsKey(product.id)) {
      _items[product.id] = _items[product.id]! + 1;
    } else {
      _items[product.id] = 1;
      _products[product.id] = product;
    }
    notifyListeners();
  }

  // Remove item from cart
  void removeItem(String productId) {
    _items.remove(productId);
    _products.remove(productId);
    notifyListeners();
  }

  // Increment quantity
  void incrementQuantity(String productId) {
    if (_items.containsKey(productId)) {
      _items[productId] = _items[productId]! + 1;
      notifyListeners();
    }
  }

  // Decrement quantity
  void decrementQuantity(String productId) {
    if (_items.containsKey(productId) && _items[productId]! > 1) {
      _items[productId] = _items[productId]! - 1;
      notifyListeners();
    }
  }

  // Get quantity for a product
  int getQuantity(String productId) {
    return _items[productId] ?? 0;
  }

  // Check if product is in cart
  bool isInCart(String productId) {
    return _items.containsKey(productId);
  }

  // Get product by id
  Product? getProduct(String productId) {
    return _products[productId];
  }

  // Get all products in cart
  List<Product> get cartProducts {
    return _items.keys
        .map((productId) => _products[productId])
        .where((product) => product != null)
        .cast<Product>()
        .toList();
  }

  // Clear cart
  void clear() {
    _items.clear();
    _products.clear();
    notifyListeners();
  }
}