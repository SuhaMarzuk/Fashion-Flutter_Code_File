class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double originalPrice;
  final String imageUrl;
  final String category;
  final double rating;
  final int reviewCount;
  final int stock;
  final bool isNew;
  final bool isSale;
  final int discountPercent;
  final List<String> colors;
  final List<String> sizes;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice = 0,
    required this.imageUrl,
    required this.category,
    this.rating = 4.5,
    this.reviewCount = 0,
    this.stock = 10,
    this.isNew = false,
    this.isSale = false,
    this.discountPercent = 0,
    this.colors = const ['Black', 'White'],
    this.sizes = const ['S', 'M', 'L', 'XL'],
  });

  double get discountedPrice {
    if (discountPercent > 0) {
      return price - (price * discountPercent / 100);
    }
    return price;
  }

  int get saveAmount {
    if (discountPercent > 0) {
      return (price - discountedPrice).toInt();
    }
    return 0;
  }
}
