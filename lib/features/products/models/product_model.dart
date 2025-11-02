/// Product model class
class Product {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? oldPrice;
  final String category;
  final List<String> images;
  final double rating;
  final int reviewCount;
  final int stock;
  final List<String> sizes;
  final List<String> colors;
  final String brand;
  final bool isFeatured;
  final bool isNew;
  final int? discount;

  Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.oldPrice,
    required this.category,
    required this.images,
    this.rating = 0.0,
    this.reviewCount = 0,
    required this.stock,
    this.sizes = const [],
    this.colors = const [],
    required this.brand,
    this.isFeatured = false,
    this.isNew = false,
    this.discount,
  });

  bool get isInStock => stock > 0;
  bool get hasDiscount => discount != null && discount! > 0;
  
  String get discountText => hasDiscount ? '$discount% OFF' : '';
}

/// Category model class
class Category {
  final String id;
  final String name;
  final String icon;
  final String image;
  final int productCount;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.image,
    this.productCount = 0,
  });
}

/// Review model class
class Review {
  final String id;
  final String productId;
  final String userName;
  final String userImage;
  final double rating;
  final String comment;
  final DateTime date;
  final List<String> images;

  Review({
    required this.id,
    required this.productId,
    required this.userName,
    required this.userImage,
    required this.rating,
    required this.comment,
    required this.date,
    this.images = const [],
  });
}
