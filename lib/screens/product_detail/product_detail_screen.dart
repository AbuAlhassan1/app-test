import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../models/product.dart';
import '../../config/constants.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/cart_provider.dart';
import '../../providers/wishlist_provider.dart';
import '../../providers/locale_provider.dart';
import '../../data/mock_data.dart';
import '../../widgets/custom_button.dart';

class ProductDetailScreen extends StatelessWidget {
  final Product product;

  const ProductDetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    final cartProvider = Get.find<CartProvider>();
    final wishlistProvider = Get.find<WishlistProvider>();
    final localeProvider = Get.find<LocaleProvider>();
    final localizations = AppLocalizations.of(context);
    final reviews = MockData.getReviewsForProduct(product.id);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(localizations.productDetails),
        trailing: Obx(() {
          final isInWishlist = wishlistProvider.isInWishlist(product.id);
          return GestureDetector(
            onTap: () {
              wishlistProvider.toggleItem(product);
            },
            child: Icon(
              isInWishlist
                  ? CupertinoIcons.heart_fill
                  : CupertinoIcons.heart,
              color: isInWishlist ? AppColors.error : null,
            ),
          );
        }),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: CustomScrollView(
                slivers: [
                  SliverToBoxAdapter(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 300,
                          color: AppColors.surfaceSecondary,
                          child: Center(
                            child: Icon(
                              CupertinoIcons.photo,
                              size: 80,
                              color: AppColors.textLight,
                            ),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.all(AppConstants.defaultPadding),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                localeProvider.isArabic
                                    ? product.nameAr
                                    : product.nameEn,
                                style: AppTextStyles.h2,
                              ),
                              const SizedBox(height: 8),
                              Row(
                                children: [
                                  Row(
                                    children: List.generate(5, (index) {
                                      return Icon(
                                        index < product.rating.floor()
                                            ? CupertinoIcons.star_fill
                                            : CupertinoIcons.star,
                                        size: 18,
                                        color: AppColors.star,
                                      );
                                    }),
                                  ),
                                  const SizedBox(width: 8),
                                  Text(
                                    '${product.rating}',
                                    style: AppTextStyles.body1.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(width: 4),
                                  Text(
                                    '(${product.reviewCount} ${localizations.reviews})',
                                    style: AppTextStyles.body2,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              Row(
                                children: [
                                  Text(
                                    localizations.formatPrice(product.price),
                                    style: AppTextStyles.h2.copyWith(
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  if (product.hasDiscount) ...[
                                    const SizedBox(width: 12),
                                    Text(
                                      localizations.formatPrice(product.originalPrice!),
                                      style: AppTextStyles.body1.copyWith(
                                        decoration: TextDecoration.lineThrough,
                                        color: AppColors.textLight,
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 4,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppColors.error,
                                        borderRadius: BorderRadius.circular(
                                          AppConstants.smallBorderRadius,
                                        ),
                                      ),
                                      child: Text(
                                        '-${product.discount!.toInt()}%',
                                        style: AppTextStyles.caption.copyWith(
                                          color: AppColors.surface,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                              const SizedBox(height: AppConstants.largePadding),
                              Text(
                                localizations.description,
                                style: AppTextStyles.h3,
                              ),
                              const SizedBox(height: 8),
                              Text(
                                localeProvider.isArabic
                                    ? product.descriptionAr
                                    : product.descriptionEn,
                                style: AppTextStyles.body1,
                              ),
                              if (product.specificationsAr != null &&
                                  product.specificationsEn != null) ...[
                                const SizedBox(height: AppConstants.largePadding),
                                Text(
                                  localizations.specifications,
                                  style: AppTextStyles.h3,
                                ),
                                const SizedBox(height: 12),
                                ...((localeProvider.isArabic
                                            ? product.specificationsAr
                                            : product.specificationsEn) ??
                                        {})
                                    .entries
                                    .map((entry) {
                                  return Padding(
                                    padding: const EdgeInsets.only(bottom: 8),
                                    child: Row(
                                      children: [
                                        Expanded(
                                          flex: 2,
                                          child: Text(
                                            entry.key,
                                            style: AppTextStyles.body1.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 3,
                                          child: Text(
                                            entry.value,
                                            style: AppTextStyles.body1,
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                }),
                              ],
                              const SizedBox(height: AppConstants.largePadding),
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    localizations.reviews,
                                    style: AppTextStyles.h3,
                                  ),
                                  Text(
                                    '${reviews.length} ${localizations.reviews}',
                                    style: AppTextStyles.body2,
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              ...reviews.map((review) {
                                return Container(
                                  margin: const EdgeInsets.only(bottom: 12),
                                  padding: const EdgeInsets.all(AppConstants.defaultPadding),
                                  decoration: BoxDecoration(
                                    color: AppColors.surfaceSecondary,
                                    borderRadius: BorderRadius.circular(
                                      AppConstants.borderRadius,
                                    ),
                                  ),
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            review.userName,
                                            style: AppTextStyles.body1.copyWith(
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          Row(
                                            children: List.generate(5, (index) {
                                              return Icon(
                                                index < review.rating.floor()
                                                    ? CupertinoIcons.star_fill
                                                    : CupertinoIcons.star,
                                                size: 14,
                                                color: AppColors.star,
                                              );
                                            }),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Text(
                                        review.comment,
                                        style: AppTextStyles.body2,
                                      ),
                                    ],
                                  ),
                                );
                              }),
                              const SizedBox(height: 80),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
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
              child: Obx(() {
                final isInCart = cartProvider.isInCart(product.id);
                return CustomButton(
                  text: isInCart
                      ? localizations.addedToCart
                      : localizations.addToCart,
                  onPressed: () {
                    if (!isInCart) {
                      cartProvider.addItem(product);
                      showCupertinoDialog(
                        context: context,
                        builder: (context) => CupertinoAlertDialog(
                          title: Text(localizations.addedToCart),
                          content: Text(
                            localeProvider.isArabic
                                ? product.nameAr
                                : product.nameEn,
                          ),
                          actions: [
                            CupertinoDialogAction(
                              child: Text(localizations.done),
                              onPressed: () => Navigator.of(context).pop(),
                            ),
                          ],
                        ),
                      );
                    }
                  },
                  color: isInCart ? AppColors.success : AppColors.primary,
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
