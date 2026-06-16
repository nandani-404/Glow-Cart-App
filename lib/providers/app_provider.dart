import 'package:flutter/material.dart';
import '../data/models/product.dart';
import '../data/sample_data.dart';

class AppProvider extends ChangeNotifier {
  // Theme
  bool _isDarkMode = false;
  bool get isDarkMode => _isDarkMode;

  void toggleDarkMode() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  // Cart
  final List<CartItem> _cartItems = [];
  List<CartItem> get cartItems => _cartItems;

  double get cartTotal => _cartItems.fold(0, (sum, item) => sum + item.total);
  double get cartDiscount => _cartItems.fold(0, (sum, item) => sum + (item.product.originalPrice - item.product.price) * item.quantity);
  int get cartItemCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  void addToCart(Product product, {String size = 'M', String color = '#FFB6C1'}) {
    final existingIndex = _cartItems.indexWhere(
      (item) => item.product.id == product.id && item.selectedSize == size && item.selectedColor == color,
    );
    if (existingIndex >= 0) {
      _cartItems[existingIndex].quantity++;
    } else {
      _cartItems.add(CartItem(product: product, selectedSize: size, selectedColor: color));
    }
    notifyListeners();
  }

  void removeFromCart(int index) {
    _cartItems.removeAt(index);
    notifyListeners();
  }

  void updateQuantity(int index, int quantity) {
    if (quantity <= 0) {
      _cartItems.removeAt(index);
    } else {
      _cartItems[index].quantity = quantity;
    }
    notifyListeners();
  }

  void clearCart() {
    _cartItems.clear();
    notifyListeners();
  }

  // Wishlist
  final List<Product> _wishlistItems = [];
  List<Product> get wishlistItems => _wishlistItems;

  bool isWishlisted(String productId) {
    return _wishlistItems.any((p) => p.id == productId);
  }

  void toggleWishlist(Product product) {
    if (isWishlisted(product.id)) {
      _wishlistItems.removeWhere((p) => p.id == product.id);
      product.isWishlisted = false;
    } else {
      _wishlistItems.add(product);
      product.isWishlisted = true;
    }
    notifyListeners();
  }

  void moveToCart(Product product) {
    addToCart(product);
    _wishlistItems.removeWhere((p) => p.id == product.id);
    product.isWishlisted = false;
    notifyListeners();
  }

  // Orders
  List<OrderModel> get orders => SampleData.orders;

  // Addresses
  List<AddressModel> get addresses => SampleData.addresses;

  // Products
  List<Product> get allProducts => SampleData.products;
  List<Category> get categories => SampleData.categories;
  List<Map<String, String>> get banners => SampleData.banners;

  List<Product> get trendingProducts => SampleData.products.where((p) => p.isTrending).toList();
  List<Product> get newProducts => SampleData.products.where((p) => p.isNew).toList();

  List<Product> getProductsByCategory(String category) {
    return SampleData.products.where((p) => p.category == category).toList();
  }

  // Bottom Navigation
  int _currentTabIndex = 0;
  int get currentTabIndex => _currentTabIndex;

  void setTabIndex(int index) {
    _currentTabIndex = index;
    notifyListeners();
  }
}
