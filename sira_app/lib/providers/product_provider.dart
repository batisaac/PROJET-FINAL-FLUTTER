import 'package:flutter/material.dart';
import '../models/product.dart';
import '../services/api_service.dart';

class ProductProvider extends ChangeNotifier {
  final ApiService _api = ApiService();

  List<Product> _products = [];
  List<Product> _filteredProducts = [];
  bool _isLoading = false;
  String _selectedCategory = 'Tous';
  String _searchQuery = '';

  List<Product> get products => _filteredProducts;
  List<Product> get allProducts => _products;
  bool get isLoading => _isLoading;
  String get selectedCategory => _selectedCategory;
  String get searchQuery => _searchQuery;

  List<String> get categories {
    final cats = _products.map((p) => p.categorie).toSet().toList();
    cats.sort();
    return ['Tous', ...cats];
  }

  void loadProducts() {
    _isLoading = true;
    notifyListeners();

    _products = _api.getProducts();
    _applyFilters();

    _isLoading = false;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    _applyFilters();
  }

  void setSearchQuery(String query) {
    _searchQuery = query;
    _applyFilters();
  }

  void _applyFilters() {
    var result = List<Product>.from(_products);

    if (_selectedCategory != 'Tous') {
      result = result.where((p) => p.categorie == _selectedCategory).toList();
    }

    if (_searchQuery.isNotEmpty) {
      final q = _searchQuery.toLowerCase();
      result = result.where((p) =>
        p.nom.toLowerCase().contains(q) ||
        p.categorie.toLowerCase().contains(q)
      ).toList();
    }

    _filteredProducts = result;
    notifyListeners();
  }

  Product? getProduct(int id) => _api.getProduct(id);
}
