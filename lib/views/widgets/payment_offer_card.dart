import 'package:flutter/material.dart';
import 'package:coupon_app/core/widgets/app_text.dart';
import 'package:coupon_app/core/constants/app_colors.dart';
import 'package:coupon_app/models/coupon_model.dart';

class PaymentOfferCard extends StatelessWidget {
  final CouponModel coupon;
  final VoidCallback? onApply;

  const PaymentOfferCard({super.key, required this.coupon, this.onApply});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(1),
        //border: Border.all(color: AppColors.border, width: 1),
        color: AppColors.primary.withOpacity(0.05),
      ),
      child: IntrinsicHeight(
        child: Row(
          children: [
            // LEFT 
            Container(
              width: 70,
              decoration: BoxDecoration(
                color: AppColors.couponBlue,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(1),
                  bottomLeft: Radius.circular(1),
                ),
              ),
              child: Center(
                child: RotatedBox(
                  quarterTurns: -1,
                  child: AppText(
                    text: coupon.price,
                    size: 25,
                    weight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),

            // RIGHT
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        AppText(
                          text: coupon.title,
                          size: 16,
                          weight: FontWeight.bold,
                        ),
                        const Spacer(),
                        TextButton.icon(
                          onPressed: coupon.isApplied ? null : onApply,
                          icon: const Icon(
                            Icons.local_offer_outlined,
                            size: 16,
                          ),
                          label: const AppText(
                            text: "Apply",
                            size: 14,
                            weight: FontWeight.w600,
                            color: AppColors.primary,
                          ),
                          style: TextButton.styleFrom(
                            foregroundColor:
                                coupon.isApplied
                                    ? Colors.grey
                                    : AppColors.primary,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            minimumSize: Size.zero,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    AppText(
                      text: coupon.description,
                      size: 14,
                      color: AppColors.textSecondary,
                    ),
                    Divider(),
                    //const SizedBox(height: 8),
                    InkWell(
                      onTap: () {
                      },
                      child: AppText(
                        text: "Read more",
                        size: 14,
                        color: AppColors.textSecondary,
                        weight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
