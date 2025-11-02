import 'package:flutter/material.dart';
import '../models/cart_model.dart';

/// Shopping cart provider
class CartProvider extends ChangeNotifier {
  final List<CartItem> _items = [];
  
  List<CartItem> get items => _items;
  
  int get itemCount => _items.fold(0, (sum, item) => sum + item.quantity);
  
  double get subtotal => _items.fold(0.0, (sum, item) => sum + item.total);
  
  double get shipping => subtotal > 50 ? 0.0 : 5.99;
  
  double get tax => subtotal * 0.08; // 8% tax
  
  double get total => subtotal + shipping + tax;
  
  bool get isEmpty => _items.isEmpty;
  
  /// Add item to cart
  void addItem(CartItem item) {
    // Check if item already exists
    final existingIndex = _items.indexWhere(
      (i) => i.productId == item.productId && 
             i.size == item.size && 
             i.color == item.color,
    );
    
    if (existingIndex >= 0) {
      // Update quantity
      _items[existingIndex] = _items[existingIndex].copyWith(
        quantity: _items[existingIndex].quantity + item.quantity,
      );
    } else {
      _items.add(item);
    }
    notifyListeners();
  }
  
  /// Remove item from cart
  void removeItem(String itemId) {
    _items.removeWhere((item) => item.id == itemId);
    notifyListeners();
  }
  
  /// Update item quantity
  void updateQuantity(String itemId, int quantity) {
    if (quantity <= 0) {
      removeItem(itemId);
      return;
    }
    
    final index = _items.indexWhere((item) => item.id == itemId);
    if (index >= 0) {
      _items[index] = _items[index].copyWith(quantity: quantity);
      notifyListeners();
    }
  }
  
  /// Clear cart
  void clearCart() {
    _items.clear();
    notifyListeners();
  }
  
  /// Get item by product ID
  CartItem? getItem(String productId) {
    try {
      return _items.firstWhere((item) => item.productId == productId);
    } catch (e) {
      return null;
    }
  }
}
