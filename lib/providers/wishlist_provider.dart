import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/product.dart';
import 'product_provider.dart';

class WishlistProvider extends GetxController {
  final RxList<Product> _items = <Product>[].obs;
  final ProductProvider _productProvider = Get.find<ProductProvider>();

  List<Product> get items => _items;
  int get itemCount => _items.length;

  @override
  void onInit() {
    super.onInit();
    _loadWishlist();
  }

  Future<void> _loadWishlist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final wishlistJson = prefs.getString('wishlist_items');
      if (wishlistJson != null) {
        final List<dynamic> productIds = json.decode(wishlistJson);
        _items.value = productIds
            .map((id) => _productProvider.getProductById(id as String))
            .whereType<Product>()
            .toList();
      }
    } catch (e) {
      print('Error loading wishlist: $e');
    }
  }

  Future<void> _saveWishlist() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final productIds = _items.map((item) => item.id).toList();
      await prefs.setString('wishlist_items', json.encode(productIds));
    } catch (e) {
      print('Error saving wishlist: $e');
    }
  }

  void toggleItem(Product product) {
    if (isInWishlist(product.id)) {
      _items.removeWhere((item) => item.id == product.id);
    } else {
      _items.add(product);
    }
    _saveWishlist();
  }

  void addItem(Product product) {
    if (!isInWishlist(product.id)) {
      _items.add(product);
      _saveWishlist();
    }
  }

  void removeItem(String productId) {
    _items.removeWhere((item) => item.id == productId);
    _saveWishlist();
  }

  bool isInWishlist(String productId) {
    return _items.any((item) => item.id == productId);
  }

  void clear() {
    _items.clear();
    _saveWishlist();
  }
}
