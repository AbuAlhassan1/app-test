import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../config/constants.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/product_provider.dart';
import '../../providers/locale_provider.dart';
import '../../providers/cart_provider.dart';
import '../../widgets/product_card.dart';
import '../search/search_screen.dart';
import '../cart/cart_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final productProvider = Get.find<ProductProvider>();
    final localeProvider = Get.find<LocaleProvider>();
    final cartProvider = Get.find<CartProvider>();
    final localizations = AppLocalizations.of(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(localizations.home),
        trailing: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            GestureDetector(
              onTap: () {
                Get.to(() => const SearchScreen());
              },
              child: const Icon(CupertinoIcons.search),
            ),
            const SizedBox(width: 16),
            GestureDetector(
              onTap: () {
                Get.to(() => const CartScreen());
              },
              child: Stack(
                children: [
                  const Icon(CupertinoIcons.cart),
                  Obx(() {
                    if (cartProvider.itemCount > 0) {
                      return Positioned(
                        right: localeProvider.isArabic ? null : 0,
                        left: localeProvider.isArabic ? 0 : null,
                        top: 0,
                        child: Container(
                          padding: const EdgeInsets.all(2),
                          decoration: const BoxDecoration(
                            color: AppColors.error,
                            shape: BoxShape.circle,
                          ),
                          constraints: const BoxConstraints(
                            minWidth: 16,
                            minHeight: 16,
                          ),
                          child: Text(
                            '${cartProvider.itemCount}',
                            style: const TextStyle(
                              color: AppColors.surface,
                              fontSize: 10,
                              fontWeight: FontWeight.bold,
                            ),
                            textAlign: TextAlign.center,
                          ),
                        ),
                      );
                    }
                    return const SizedBox.shrink();
                  }),
                ],
              ),
            ),
          ],
        ),
      ),
      child: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _buildCategoriesSection(context, localizations, localeProvider, productProvider),
                    const SizedBox(height: AppConstants.largePadding),
                    _buildSectionHeader(
                      context,
                      localizations.featured,
                      () {},
                    ),
                    const SizedBox(height: AppConstants.defaultPadding),
                  ],
                ),
              ),
            ),
            Obx(() {
              final featured = productProvider.featuredProducts;
              return SliverPadding(
                padding: const EdgeInsets.symmetric(
                  horizontal: AppConstants.defaultPadding,
                ),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: AppConstants.defaultPadding,
                    mainAxisSpacing: AppConstants.defaultPadding,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return ProductCard(product: featured[index]);
                    },
                    childCount: featured.length > 6 ? 6 : featured.length,
                  ),
                ),
              );
            }),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: AppConstants.defaultPadding),
                    _buildSectionHeader(
                      context,
                      localizations.newArrivals,
                      () {},
                    ),
                    const SizedBox(height: AppConstants.defaultPadding),
                  ],
                ),
              ),
            ),
            Obx(() {
              final newProducts = productProvider.newProducts;
              return SliverPadding(
                padding: const EdgeInsets.only(
                  left: AppConstants.defaultPadding,
                  right: AppConstants.defaultPadding,
                  bottom: AppConstants.largePadding,
                ),
                sliver: SliverGrid(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: AppConstants.defaultPadding,
                    mainAxisSpacing: AppConstants.defaultPadding,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (context, index) {
                      return ProductCard(product: newProducts[index]);
                    },
                    childCount: newProducts.length > 6 ? 6 : newProducts.length,
                  ),
                ),
              );
            }),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(
    BuildContext context,
    String title,
    VoidCallback onSeeAll,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: AppTextStyles.h3,
        ),
      ],
    );
  }

  Widget _buildCategoriesSection(
    BuildContext context,
    AppLocalizations localizations,
    LocaleProvider localeProvider,
    ProductProvider productProvider,
  ) {
    final categories = [
      {'id': 'electronics', 'icon': CupertinoIcons.device_phone_portrait, 'name': localizations.electronics},
      {'id': 'fashion', 'icon': CupertinoIcons.tag, 'name': localizations.fashion},
      {'id': 'home_kitchen', 'icon': CupertinoIcons.house, 'name': localizations.homeAndKitchen},
      {'id': 'beauty', 'icon': CupertinoIcons.sparkles, 'name': localizations.beauty},
      {'id': 'sports', 'icon': CupertinoIcons.sportscourt, 'name': localizations.sports},
      {'id': 'books', 'icon': CupertinoIcons.book, 'name': localizations.books},
      {'id': 'toys', 'icon': CupertinoIcons.game_controller, 'name': localizations.toys},
      {'id': 'automotive', 'icon': CupertinoIcons.car, 'name': localizations.automotive},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          localizations.categories,
          style: AppTextStyles.h3,
        ),
        const SizedBox(height: AppConstants.defaultPadding),
        SizedBox(
          height: 80,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            itemBuilder: (context, index) {
              final category = categories[index];
              return Padding(
                padding: EdgeInsets.only(
                  right: localeProvider.isArabic ? 0 : AppConstants.defaultPadding,
                  left: localeProvider.isArabic ? AppConstants.defaultPadding : 0,
                ),
                child: GestureDetector(
                  onTap: () {
                    productProvider.setCategory(category['id'] as String);
                    Get.to(() => const SearchScreen());
                  },
                  child: Column(
                    children: [
                      Container(
                        width: 56,
                        height: 56,
                        decoration: BoxDecoration(
                          color: AppColors.primaryLight.withOpacity(0.2),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          category['icon'] as IconData,
                          color: AppColors.primary,
                          size: 28,
                        ),
                      ),
                      const SizedBox(height: 4),
                      SizedBox(
                        width: 70,
                        child: Text(
                          category['name'] as String,
                          style: AppTextStyles.caption,
                          textAlign: TextAlign.center,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
