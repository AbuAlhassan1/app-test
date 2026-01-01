import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';
import '../models/user.dart';

class AuthProvider extends GetxController {
  final Rx<User?> _currentUser = Rx<User?>(null);
  final RxBool _isLoading = false.obs;

  User? get currentUser => _currentUser.value;
  bool get isAuthenticated => _currentUser.value != null;
  bool get isLoading => _isLoading.value;

  @override
  void onInit() {
    super.onInit();
    _loadUser();
  }

  Future<void> _loadUser() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final userJson = prefs.getString('current_user');
      if (userJson != null) {
        _currentUser.value = User.fromJson(json.decode(userJson));
      }
    } catch (e) {
      print('Error loading user: $e');
    }
  }

  Future<bool> signIn(String email, String password) async {
    try {
      _isLoading.value = true;
      
      await Future.delayed(const Duration(seconds: 1));
      
      final user = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        fullName: 'مستخدم تجريبي',
        createdAt: DateTime.now(),
      );

      _currentUser.value = user;
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user', json.encode(user.toJson()));
      
      _isLoading.value = false;
      return true;
    } catch (e) {
      _isLoading.value = false;
      return false;
    }
  }

  Future<bool> signUp({
    required String email,
    required String password,
    required String fullName,
    String? phone,
  }) async {
    try {
      _isLoading.value = true;
      
      await Future.delayed(const Duration(seconds: 1));
      
      final user = User(
        id: 'user_${DateTime.now().millisecondsSinceEpoch}',
        email: email,
        fullName: fullName,
        phone: phone,
        createdAt: DateTime.now(),
      );

      _currentUser.value = user;
      
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user', json.encode(user.toJson()));
      
      _isLoading.value = false;
      return true;
    } catch (e) {
      _isLoading.value = false;
      return false;
    }
  }

  Future<void> signOut() async {
    _currentUser.value = null;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('current_user');
  }

  Future<bool> updateProfile({
    String? fullName,
    String? phone,
    String? address,
  }) async {
    if (_currentUser.value == null) return false;

    try {
      _isLoading.value = true;
      
      await Future.delayed(const Duration(milliseconds: 500));
      
      _currentUser.value = _currentUser.value!.copyWith(
        fullName: fullName ?? _currentUser.value!.fullName,
        phone: phone ?? _currentUser.value!.phone,
        address: address ?? _currentUser.value!.address,
      );

      final prefs = await SharedPreferences.getInstance();
      await prefs.setString('current_user', json.encode(_currentUser.value!.toJson()));
      
      _isLoading.value = false;
      return true;
    } catch (e) {
      _isLoading.value = false;
      return false;
    }
  }
}
