import 'package:flutter/material.dart';
import '../models/course_model.dart';
import '../services/api_service.dart';
import 'package:itechskill_app/providers/cart_provider.dart';
class CartProvider extends ChangeNotifier {
  List<Course> _cartItems = [];
  bool _isLoading = false;
  String? _error;
  double _discount = 0;
  String? _couponCode;

  List<Course> get cartItems => List.unmodifiable(_cartItems);
  int get cartCount => _cartItems.length;
  bool get isLoading => _isLoading;
  String? get error => _error;
  double get discount => _discount;
  String? get couponCode => _couponCode;

  double get cartTotal => _cartItems.fold(0, (sum, item) => sum + item.price);
  
  double get cartOriginalTotal => _cartItems.fold(0, (sum, item) => sum + (item.originalPrice > 0 ? item.originalPrice : item.price));
  
  double get finalTotal => cartTotal - _discount;

  // Fetch cart from backend
  Future<void> fetchCart() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      final response = await ApiService.getCart();
      if (response['items'] != null) {
        _cartItems = (response['items'] as List)
            .map((item) => Course.fromJson(item['course'] ?? item))
            .toList();
        _discount = (response['discount'] ?? 0).toDouble();
        _couponCode = response['couponCode'];
      }
    } catch (e) {
      _error = e.toString();
      debugPrint('Error fetching cart: $e');
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Add to cart
  Future<bool> addToCart(Course course) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.addToCart(course.id);
      if (response['success'] == true) {
        await fetchCart(); // Refresh cart
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Remove from cart
  Future<bool> removeFromCart(Course course) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.removeFromCart(course.id);
      if (response['success'] == true) {
        await fetchCart();
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Remove by ID
  Future<bool> removeFromCartById(String courseId) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.removeFromCart(courseId);
      if (response['success'] == true) {
        await fetchCart();
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Clear cart
  Future<bool> clearCart() async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.clearCart();
      if (response['success'] == true) {
        _cartItems.clear();
        _discount = 0;
        _couponCode = null;
        notifyListeners();
        return true;
      }
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Apply coupon
  Future<bool> applyCoupon(String code) async {
    _isLoading = true;
    notifyListeners();

    try {
      final response = await ApiService.applyCoupon(code);
      if (response['success'] == true) {
        await fetchCart();
        return true;
      }
      _error = response['message'] ?? 'Invalid coupon';
      return false;
    } catch (e) {
      _error = e.toString();
      return false;
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Check if course is in cart
  bool isInCart(Course course) {
    return _cartItems.any((item) => item.id == course.id);
  }

  // Get cart item by ID
  Course? getCartItem(String courseId) {
    try {
      return _cartItems.firstWhere((item) => item.id == courseId);
    } catch (e) {
      return null;
    }
  }
}