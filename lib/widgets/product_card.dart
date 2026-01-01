import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../models/product.dart';
import '../config/constants.dart';
import '../providers/wishlist_provider.dart';
import '../providers/locale_provider.dart';
import '../l10n/app_localizations.dart';
import '../screens/product_detail/product_detail_screen.dart';

class ProductCard extends StatelessWidget {
  final Product product;
  final bool showWishlistButton;

  const ProductCard({
    super.key,
    required this.product,
    this.showWishlistButton = true,
  });

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Get.find<WishlistProvider>();
    final localeProvider = Get.find<LocaleProvider>();
    final localizations = AppLocalizations.of(context);

    return GestureDetector(
      onTap: () {
        Get.to(() => ProductDetailScreen(product: product));
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
          boxShadow: [
            BoxShadow(
              color: CupertinoColors.systemGrey.withOpacity(0.1),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Container(
                  height: 150,
                  decoration: BoxDecoration(
                    color: AppColors.surfaceSecondary,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(AppConstants.borderRadius),
                    ),
                  ),
                  child: Center(
                    child: Icon(
                      CupertinoIcons.photo,
                      size: 48,
                      color: AppColors.textLight,
                    ),
                  ),
                ),
                if (product.hasDiscount)
                  Positioned(
                    top: 8,
                    left: localeProvider.isArabic ? null : 8,
                    right: localeProvider.isArabic ? 8 : null,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.error,
                        borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
                      ),
                      child: Text(
                        '-${product.discount!.toInt()}%',
                        style: AppTextStyles.caption.copyWith(
                          color: AppColors.surface,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                if (showWishlistButton)
                  Positioned(
                    top: 8,
                    right: localeProvider.isArabic ? null : 8,
                    left: localeProvider.isArabic ? 8 : null,
                    child: Obx(() {
                      final isInWishlist = wishlistProvider.isInWishlist(product.id);
                      return GestureDetector(
                        onTap: () {
                          wishlistProvider.toggleItem(product);
                        },
                        child: Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            color: AppColors.surface,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: CupertinoColors.systemGrey.withOpacity(0.2),
                                blurRadius: 4,
                              ),
                            ],
                          ),
                          child: Icon(
                            isInWishlist
                                ? CupertinoIcons.heart_fill
                                : CupertinoIcons.heart,
                            size: 18,
                            color: isInWishlist
                                ? AppColors.error
                                : AppColors.textSecondary,
                          ),
                        ),
                      );
                    }),
                  ),
              ],
            ),
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.smallPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      localeProvider.isArabic ? product.nameAr : product.nameEn,
                      style: AppTextStyles.body2,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    const Spacer(),
                    Row(
                      children: [
                        Icon(
                          CupertinoIcons.star_fill,
                          size: 14,
                          color: AppColors.star,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '${product.rating}',
                          style: AppTextStyles.caption,
                        ),
                        const SizedBox(width: 4),
                        Text(
                          '(${product.reviewCount})',
                          style: AppTextStyles.caption,
                        ),
                      ],
                    ),
                    const SizedBox(height: 4),
                    Row(
                      children: [
                        Text(
                          localizations.formatPrice(product.price),
                          style: AppTextStyles.price.copyWith(fontSize: 16),
                        ),
                        if (product.hasDiscount) ...[
                          const SizedBox(width: 8),
                          Text(
                            localizations.formatPrice(product.originalPrice!),
                            style: AppTextStyles.caption.copyWith(
                              decoration: TextDecoration.lineThrough,
                            ),
                          ),
                        ],
                      ],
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
