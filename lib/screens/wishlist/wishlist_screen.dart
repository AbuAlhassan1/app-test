import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../config/constants.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/wishlist_provider.dart';
import '../../widgets/product_card.dart';

class WishlistScreen extends StatelessWidget {
  const WishlistScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final wishlistProvider = Get.find<WishlistProvider>();
    final localizations = AppLocalizations.of(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(localizations.wishlist),
      ),
      child: SafeArea(
        child: Obx(() {
          if (wishlistProvider.items.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.heart,
                    size: 80,
                    color: AppColors.textLight,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  Text(
                    'قائمة المفضلة فارغة',
                    style: AppTextStyles.h3,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'لم تقم بإضافة أي منتجات للمفضلة',
                    style: AppTextStyles.body2,
                  ),
                ],
              ),
            );
          }

          return GridView.builder(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.7,
              crossAxisSpacing: AppConstants.defaultPadding,
              mainAxisSpacing: AppConstants.defaultPadding,
            ),
            itemCount: wishlistProvider.items.length,
            itemBuilder: (context, index) {
              return ProductCard(product: wishlistProvider.items[index]);
            },
          );
        }),
      ),
    );
  }
}
