import 'package:flutter/material.dart';
import 'package:coupon_app/core/widgets/app_text.dart';
import 'package:coupon_app/core/constants/app_colors.dart';

class BookingCard extends StatelessWidget {
  final String originalPrice;
  final String discountedPrice;
  final String dateRange;
  final int guests;
  final VoidCallback? onReserve;
  
  const BookingCard({
    super.key,
    required this.originalPrice,
    required this.discountedPrice,
    required this.dateRange,
    required this.guests,
    this.onReserve,
  });
  
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border, width: 1),
        color: AppColors.secondary,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Prices
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      AppText(
                     text:   "↑$originalPrice",
                        size: 24,
                        weight: FontWeight.bold,
                        color: AppColors.priceRed,
                      ),
                      const SizedBox(width: 8),
                      AppText(
                      text:  discountedPrice,
                        size: 18,
                        weight: FontWeight.w600,
                        color: AppColors.priceGreen,
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  AppText(
                 text:   "$dateRange | $guests guests",
                    size: 14,
                    color: AppColors.textSecondary,
                  ),
                ],
              ),
            ],
          ),
          
          const SizedBox(height: 16),
          
          // Reserve btn
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: onReserve,
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                elevation: 0,
                shadowColor: Colors.transparent,
              ),
              child: const AppText(
               text: "Reserve",
                size: 16,
                weight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}