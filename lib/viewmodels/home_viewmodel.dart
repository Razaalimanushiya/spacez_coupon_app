import 'package:flutter/material.dart';
import '../models/coupon_model.dart';

class HomeViewModel extends ChangeNotifier {
  List<CouponModel> _coupons = [];
  bool _isLoading = false;
  String _originalPrice = "₹19,500";
  String _discountedPrice = "₹16,000 for 2 nights";
  String _dateRange = "24 Apr - 26 Apr";
  int _guests = 8;
  TimeOfDay _currentTime = const TimeOfDay(hour: 9, minute: 30);
  
  List<CouponModel> get coupons => _coupons;
  bool get isLoading => _isLoading;
  String get originalPrice => _originalPrice;
  String get discountedPrice => _discountedPrice;
  String get dateRange => _dateRange;
  int get guests => _guests;
  TimeOfDay get currentTime => _currentTime;
  
  HomeViewModel() {
    _loadData();
  }
  
  Future<void> _loadData() async {
    _isLoading = true;
    notifyListeners();
    
    
    await Future.delayed(const Duration(milliseconds: 300));
    
    _coupons = [
      CouponModel(
        id: "1",
        title: "LONGSTAY",
        description: "15% off when you book for 5 days or more and 20% off when you book for 30 days or more.",
        price: "₹6,900",
        type: "coupon",
      ),
      CouponModel(
        id: "2",
        title: "LONGSTAY",
        description: "15% off when you book for 5 days or more and 20% off when you book for 30 days or more.",
        price: "₹6,900",
        type: "coupon",
      ),
      CouponModel(
        id: "3",
        title: "LONGSTAY",
        description: "15% off when you book for 5 days",
        price: "₹3,900",
        type: "payment_offer",
        offerText: "Book now & Unlock exclusive rewards!",
      ),
    ];
    
    _isLoading = false;
    notifyListeners();
  }
  
  void applyCoupon(String couponId) {
    final index = _coupons.indexWhere((c) => c.id == couponId);
    if (index != -1) {
      _coupons[index] = _coupons[index].copyWith(isApplied: true);
      notifyListeners();
    }
  }
  
  void refresh() {
    _loadData();
  }
}