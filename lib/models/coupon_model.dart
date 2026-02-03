class CouponModel {
  final String id;
  final String title;
  final String description;
  final String price;
  final String type; 
  final String? discountText;
  final String? offerText;
  final bool isApplied;
  
  CouponModel({
    required this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.type,
    this.discountText,
    this.offerText,
    this.isApplied = false,
  });
  
  CouponModel copyWith({
    String? id,
    String? title,
    String? description,
    String? price,
    String? type,
    String? discountText,
    String? offerText,
    bool? isApplied,
  }) {
    return CouponModel(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      price: price ?? this.price,
      type: type ?? this.type,
      discountText: discountText ?? this.discountText,
      offerText: offerText ?? this.offerText,
      isApplied: isApplied ?? this.isApplied,
    );
  }
}