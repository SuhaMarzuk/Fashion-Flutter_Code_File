import 'product.dart';

class CartItem {
  final Product product;
  int quantity;
  final String selectedColor;
  final String selectedSize;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.selectedColor = 'Black',
    this.selectedSize = 'M',
  });

  double get totalPrice => product.discountedPrice * quantity;
}
