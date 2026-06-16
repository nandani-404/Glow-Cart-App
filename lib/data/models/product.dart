class Product {
  final String id;
  final String name;
  final String brand;
  final String description;
  final double price;
  final double originalPrice;
  final String imageUrl;
  final List<String> images;
  final double rating;
  final int reviewCount;
  final String category;
  final List<String> sizes;
  final List<String> colors;
  final bool isNew;
  final bool isTrending;
  final int discount;
  bool isWishlisted;

  Product({
    required this.id,
    required this.name,
    required this.brand,
    required this.description,
    required this.price,
    required this.originalPrice,
    required this.imageUrl,
    this.images = const [],
    required this.rating,
    required this.reviewCount,
    required this.category,
    this.sizes = const ['S', 'M', 'L', 'XL'],
    this.colors = const ['#FFB6C1', '#C8A2C8', '#FFD1DC', '#FFFFFF'],
    this.isNew = false,
    this.isTrending = false,
    this.discount = 0,
    this.isWishlisted = false,
  });
}

class Category {
  final String id;
  final String name;
  final String icon;
  final String imageUrl;

  Category({
    required this.id,
    required this.name,
    required this.icon,
    required this.imageUrl,
  });
}

class CartItem {
  final Product product;
  int quantity;
  final String selectedSize;
  final String selectedColor;

  CartItem({
    required this.product,
    this.quantity = 1,
    this.selectedSize = 'M',
    this.selectedColor = '#FFB6C1',
  });

  double get total => product.price * quantity;
}

class OrderModel {
  final String id;
  final List<CartItem> items;
  final double totalAmount;
  final String status;
  final DateTime orderDate;
  final String address;

  OrderModel({
    required this.id,
    required this.items,
    required this.totalAmount,
    required this.status,
    required this.orderDate,
    required this.address,
  });
}

class AddressModel {
  final String id;
  final String name;
  final String phone;
  final String addressLine1;
  final String addressLine2;
  final String city;
  final String state;
  final String pincode;
  final bool isDefault;

  AddressModel({
    required this.id,
    required this.name,
    required this.phone,
    required this.addressLine1,
    this.addressLine2 = '',
    required this.city,
    required this.state,
    required this.pincode,
    this.isDefault = false,
  });
}
