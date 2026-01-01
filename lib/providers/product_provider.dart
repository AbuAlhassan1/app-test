import 'package:get/get.dart';
import '../models/product.dart';
import '../data/mock_data.dart';

class ProductProvider extends GetxController {
  final RxList<Product> _products = <Product>[].obs;
  final RxList<Product> _filteredProducts = <Product>[].obs;
  final RxString _searchQuery = ''.obs;
  final RxString _selectedCategory = ''.obs;
  final RxDouble _minPrice = 0.0.obs;
  final RxDouble _maxPrice = double.infinity.obs;
  final RxDouble _minRating = 0.0.obs;
  final RxString _sortBy = 'relevance'.obs;

  List<Product> get products => _products;
  List<Product> get filteredProducts => _filteredProducts;
  List<Product> get featuredProducts => _products.where((p) => p.isFeatured).toList();
  List<Product> get newProducts => _products.where((p) => p.isNew).toList();
  String get selectedCategory => _selectedCategory.value;

  @override
  void onInit() {
    super.onInit();
    _loadProducts();
  }

  void _loadProducts() {
    _products.value = MockData.products;
    _applyFilters();
  }

  Product? getProductById(String id) {
    try {
      return _products.firstWhere((p) => p.id == id);
    } catch (e) {
      return null;
    }
  }

  List<Product> getProductsByCategory(String category) {
    return _products.where((p) => p.category == category).toList();
  }

  void setSearchQuery(String query) {
    _searchQuery.value = query.toLowerCase();
    _applyFilters();
  }

  void setCategory(String category) {
    _selectedCategory.value = category;
    _applyFilters();
  }

  void clearCategory() {
    _selectedCategory.value = '';
    _applyFilters();
  }

  void setPriceRange(double min, double max) {
    _minPrice.value = min;
    _maxPrice.value = max;
    _applyFilters();
  }

  void setMinRating(double rating) {
    _minRating.value = rating;
    _applyFilters();
  }

  void setSortBy(String sortBy) {
    _sortBy.value = sortBy;
    _applyFilters();
  }

  void clearFilters() {
    _searchQuery.value = '';
    _selectedCategory.value = '';
    _minPrice.value = 0.0;
    _maxPrice.value = double.infinity;
    _minRating.value = 0.0;
    _sortBy.value = 'relevance';
    _applyFilters();
  }

  void _applyFilters() {
    var filtered = List<Product>.from(_products);

    if (_searchQuery.value.isNotEmpty) {
      filtered = filtered.where((p) {
        return p.nameAr.toLowerCase().contains(_searchQuery.value) ||
               p.nameEn.toLowerCase().contains(_searchQuery.value) ||
               p.descriptionAr.toLowerCase().contains(_searchQuery.value) ||
               p.descriptionEn.toLowerCase().contains(_searchQuery.value);
      }).toList();
    }

    if (_selectedCategory.value.isNotEmpty) {
      filtered = filtered.where((p) => p.category == _selectedCategory.value).toList();
    }

    filtered = filtered.where((p) => 
      p.price >= _minPrice.value && p.price <= _maxPrice.value
    ).toList();

    filtered = filtered.where((p) => p.rating >= _minRating.value).toList();

    switch (_sortBy.value) {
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
        filtered.sort((a, b) => b.isNew ? 1 : -1);
        break;
      case 'popularity':
        filtered.sort((a, b) => b.reviewCount.compareTo(a.reviewCount));
        break;
      default:
        break;
    }

    _filteredProducts.value = filtered;
  }
}
