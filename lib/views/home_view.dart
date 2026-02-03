import 'package:coupon_app/core/constants/app_colors.dart';
import 'package:coupon_app/views/widgets/bottomNav.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:coupon_app/core/widgets/app_text.dart';
import '../viewmodels/home_viewmodel.dart';
import 'widgets/coupon_card.dart';
import 'widgets/payment_offer_card.dart';

class HomeView extends StatelessWidget {
  const HomeView({super.key});

  @override
  Widget build(BuildContext context) {
    final viewModel = context.watch<HomeViewModel>();

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(110), // 60 + 50
        child: SafeArea(
          bottom: false,
          child: Column(
            children: [
              Container(
                height: 60, // ✅ FIXED
                padding: const EdgeInsets.symmetric(horizontal: 16),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  border: Border(bottom: BorderSide(color: Color(0xFFE0E0E0))),
                ),
                child: Row(
                  children: [
                    Image.asset(
                      "assets/images/spacez_logo.png",
                      height: 28,
                      fit: BoxFit.contain,
                    ),
                    const Spacer(),
                    IconButton(
                      icon: const Icon(
                        Icons.menu,
                        color: AppColors.primary,
                        size: 26,
                      ),
                      onPressed: () {},
                    ),
                  ],
                ),
              ),

              Container(
                height: 50,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const SizedBox(width: 4),
                    const Text(
                      "Coupons",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),

      body:
          viewModel.isLoading
              ? const Center(child: CircularProgressIndicator())
              : SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    ...viewModel.coupons
                        .where((c) => c.type == "coupon")
                        .map(
                          (coupon) => CouponCard(
                            coupon: coupon,
                            onApply: () {
                              viewModel.applyCoupon(coupon.id);
                            },
                          ),
                        ),

                    const SizedBox(height: 24),

                    const AppText(
                      text: "Payment offers:",
                      size: 18,
                      weight: FontWeight.w600,
                    ),

                    const SizedBox(height: 16),

                    ...viewModel.coupons
                        .where((c) => c.type == "payment_offer")
                        .map(
                          (coupon) => PaymentOfferCard(
                            coupon: coupon,
                            onApply: () {
                              viewModel.applyCoupon(coupon.id);
                            },
                          ),
                        ),

                    const SizedBox(height: 120),
                  ],
                ),
              ),

      bottomNavigationBar: BookingBottomBar(
        originalPrice: 19500,
        discountedPrice: 16000,
        dateRange: "24 Apr - 26 Apr",
        guests: 8,
        onReserve: () {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text("Reserving your booking...")),
          );
        },
      ),
    );
  }
}
