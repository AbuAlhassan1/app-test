import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../config/constants.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/cart_provider.dart';
import '../../providers/locale_provider.dart';
import '../../providers/auth_provider.dart';
import '../../widgets/custom_button.dart';
import '../checkout/checkout_screen.dart';
import '../auth/sign_in_screen.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Get.find<CartProvider>();
    final localeProvider = Get.find<LocaleProvider>();
    final authProvider = Get.find<AuthProvider>();
    final localizations = AppLocalizations.of(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(localizations.myCart),
      ),
      child: SafeArea(
        child: Obx(() {
          if (cartProvider.items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.cart,
                    size: 80,
                    color: AppColors.textLight,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  Text(
                    localizations.cartEmpty,
                    style: AppTextStyles.h3,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    localizations.cartEmptyDesc,
                    style: AppTextStyles.body2,
                  ),
                ],
              ),
            );
          }

          return Column(
            children: [
              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                  itemCount: cartProvider.items.length,
                  itemBuilder: (context, index) {
                    final item = cartProvider.items[index];
                    return Container(
                      margin: const EdgeInsets.only(
                        bottom: AppConstants.defaultPadding,
                      ),
                      padding: const EdgeInsets.all(AppConstants.defaultPadding),
                      decoration: BoxDecoration(
                        color: AppColors.surface,
                        borderRadius: BorderRadius.circular(
                          AppConstants.borderRadius,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: CupertinoColors.systemGrey.withOpacity(0.1),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 80,
                            height: 80,
                            decoration: BoxDecoration(
                              color: AppColors.surfaceSecondary,
                              borderRadius: BorderRadius.circular(
                                AppConstants.smallBorderRadius,
                              ),
                            ),
                            child: Icon(
                              CupertinoIcons.photo,
                              size: 32,
                              color: AppColors.textLight,
                            ),
                          ),
                          const SizedBox(width: AppConstants.defaultPadding),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  localeProvider.isArabic
                                      ? item.product.nameAr
                                      : item.product.nameEn,
                                  style: AppTextStyles.body1,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  localizations.formatPrice(item.product.price),
                                  style: AppTextStyles.price,
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(width: AppConstants.defaultPadding),
                          Column(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  cartProvider.removeItem(item.product.id);
                                },
                                child: Icon(
                                  CupertinoIcons.trash,
                                  size: 20,
                                  color: AppColors.error,
                                ),
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      cartProvider.decrementQuantity(
                                        item.product.id,
                                      );
                                    },
                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: AppColors.surfaceSecondary,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: const Icon(
                                        CupertinoIcons.minus,
                                        size: 16,
                                      ),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Text(
                                      '${item.quantity}',
                                      style: AppTextStyles.body1.copyWith(
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      cartProvider.incrementQuantity(
                                        item.product.id,
                                      );
                                    },
                                    child: Container(
                                      width: 28,
                                      height: 28,
                                      decoration: BoxDecoration(
                                        color: AppColors.primary,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                      child: const Icon(
                                        CupertinoIcons.plus,
                                        size: 16,
                                        color: AppColors.surface,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
              Container(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  boxShadow: [
                    BoxShadow(
                      color: CupertinoColors.systemGrey.withOpacity(0.2),
                      blurRadius: 8,
                      offset: const Offset(0, -2),
                    ),
                  ],
                ),
                child: Column(
                  children: [
                    _buildSummaryRow(
                      localizations.subtotal,
                      localizations.formatPrice(cartProvider.subtotal),
                    ),
                    const SizedBox(height: 8),
                    _buildSummaryRow(
                      localizations.shipping,
                      cartProvider.shippingCost == 0
                          ? localizations.free
                          : localizations.formatPrice(cartProvider.shippingCost),
                    ),
                    Container(
                      height: 1,
                      color: AppColors.divider,
                      margin: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    _buildSummaryRow(
                      localizations.total,
                      localizations.formatPrice(cartProvider.total),
                      isTotal: true,
                    ),
                    const SizedBox(height: AppConstants.defaultPadding),
                    CustomButton(
                      text: localizations.proceedToCheckout,
                      onPressed: () {
                        if (authProvider.isAuthenticated) {
                          Get.to(() => const CheckoutScreen());
                        } else {
                          Get.to(() => const SignInScreen());
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          );
        }),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value, {bool isTotal = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: isTotal
              ? AppTextStyles.h3
              : AppTextStyles.body1,
        ),
        Text(
          value,
          style: isTotal
              ? AppTextStyles.h3.copyWith(color: AppColors.primary)
              : AppTextStyles.body1.copyWith(fontWeight: FontWeight.w600),
        ),
      ],
    );
  }
}
