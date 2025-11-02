import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../data/sample_data.dart';

/// Product provider for managing products
class ProductProvider extends ChangeNotifier {
  List<Product> _products = [];
  List<Product> _wishlist = [];
  List<Product> _recentlyViewed = [];
  String _selectedCategory = 'All';
  String _searchQuery = '';
  String _sortBy = 'popular';
  
  ProductProvider() {
    _products = SampleData.products;
  }
  
  List<Product> get products => _getFilteredProducts();
  List<Product> get wishlist => _wishlist;
  List<Product> get recentlyViewed => _recentlyViewed;
  List<Product> get featuredProducts => 
      _products.where((p) => p.isFeatured).toList();
  List<Product> get newProducts => 
      _products.where((p) => p.isNew).toList();
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;
  
  List<Category> get categories => SampleData.categories;
  
  /// Get filtered and sorted products
  List<Product> _getFilteredProducts() {
    var filtered = _products;
    
    // Filter by category
    if (_selectedCategory != 'All') {
      filtered = filtered.where((p) => p.category == _selectedCategory).toList();
    }
    
    // Filter by search query
    if (_searchQuery.isNotEmpty) {
      filtered = filtered.where((p) => 
        p.name.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        p.description.toLowerCase().contains(_searchQuery.toLowerCase()) ||
        p.brand.toLowerCase().contains(_searchQuery.toLowerCase())
      ).toList();
    }
    
    // Sort products
    switch (_sortBy) {
      case 'price_low':
        filtered.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price_high':
        filtered.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'rating':
        filtered.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'newest':
        filtered.sort((a, b) => (b.isNew ? 1 : 0).compareTo(a.isNew ? 1 : 0));
        break;
      default:
        // Popular (by review count)
        filtered.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
    }
    
    return filtered;
  }
  
  /// Set selected category
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }
  
  /// Set search query
  void setSearchQuery(String query) {
    _searchQuery = query;
    notifyListeners();
  }
  
  /// Set sort option
  void setSortBy(String sortBy) {
    _sortBy = sortBy;
    notifyListeners();
  }
  
  /// Get product by ID
  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }
  
  /// Toggle wishlist
  void toggleWishlist(Product product) {
    final index = _wishlist.indexWhere((p) => p.id == product.id);
    if (index >= 0) {
      _wishlist.removeAt(index);
    } else {
      _wishlist.add(product);
    }
    notifyListeners();
  }
  
  /// Check if product is in wishlist
  bool isInWishlist(String productId) {
    return _wishlist.any((p) => p.id == productId);
  }
  
  /// Add to recently viewed
  void addToRecentlyViewed(Product product) {
    _recentlyViewed.removeWhere((p) => p.id == product.id);
    _recentlyViewed.insert(0, product);
    if (_recentlyViewed.length > 10) {
      _recentlyViewed.removeLast();
    }
    notifyListeners();
  }
  
  /// Get reviews for product
  List<Review> getReviews(String productId) {
    return SampleData.reviews.where((r) => r.productId == productId).toList();
  }
}
