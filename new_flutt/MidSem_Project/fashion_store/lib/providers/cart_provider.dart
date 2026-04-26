import 'package:flutter/material.dart';
import '../models/cart_item.dart';
import '../models/product.dart';

class CartProvider with ChangeNotifier {
  List<CartItem> _items = [];

  List<CartItem> get items => _items;

  int get itemCount => _items.length;

  double get totalAmount {
    double total = 0;
    for (var item in _items) {
      total += item.totalPrice;
    }
    return total;
  }

  double get shippingCost => totalAmount > 100 ? 0 : 5.99;

  double get taxAmount => totalAmount * 0.1;

  double get grandTotal => totalAmount + shippingCost + taxAmount;

  void addItem(Product product, {String color = 'Black', String size = 'M'}) {
    final existingIndex = _items.indexWhere(
      (item) =>
          item.product.id == product.id &&
          item.selectedColor == color &&
          item.selectedSize == size,
    );

    if (existingIndex >= 0) {
      _items[existingIndex].quantity++;
    } else {
      _items.add(CartItem(
        product: product,
        quantity: 1,
        selectedColor: color,
        selectedSize: size,
      ));
    }
    notifyListeners();
  }

  void removeItem(String productId,
      {String color = 'Black', String size = 'M'}) {
    _items.removeWhere(
      (item) =>
          item.product.id == productId &&
          item.selectedColor == color &&
          item.selectedSize == size,
    );
    notifyListeners();
  }

  void updateQuantity(String productId, int newQuantity,
      {String color = 'Black', String size = 'M'}) {
    final index = _items.indexWhere(
      (item) =>
          item.product.id == productId &&
          item.selectedColor == color &&
          item.selectedSize == size,
    );
    if (index >= 0 && newQuantity > 0) {
      _items[index].quantity = newQuantity;
      notifyListeners();
    } else if (newQuantity == 0) {
      removeItem(productId, color: color, size: size);
    }
  }

  void clearCart() {
    _items.clear();
    notifyListeners();
  }
}
