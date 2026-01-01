import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../config/constants.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/product_provider.dart';
import '../../widgets/product_card.dart';
import '../../widgets/custom_text_field.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _showFilterSheet(BuildContext context) {
    final productProvider = Get.find<ProductProvider>();
    final localizations = AppLocalizations.of(context);
    
    showCupertinoModalPopup(
      context: context,
      builder: (context) => CupertinoActionSheet(
        title: Text(localizations.sortBy),
        actions: [
          CupertinoActionSheetAction(
            onPressed: () {
              productProvider.setSortBy('relevance');
              Navigator.pop(context);
            },
            child: Text(localizations.relevance),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              productProvider.setSortBy('newest');
              Navigator.pop(context);
            },
            child: Text(localizations.newest),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              productProvider.setSortBy('price_low');
              Navigator.pop(context);
            },
            child: Text(localizations.priceLowToHigh),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              productProvider.setSortBy('price_high');
              Navigator.pop(context);
            },
            child: Text(localizations.priceHighToLow),
          ),
          CupertinoActionSheetAction(
            onPressed: () {
              productProvider.setSortBy('popularity');
              Navigator.pop(context);
            },
            child: Text(localizations.popularity),
          ),
        ],
        cancelButton: CupertinoActionSheetAction(
          onPressed: () => Navigator.pop(context),
          child: Text(localizations.cancel),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final productProvider = Get.find<ProductProvider>();
    final localizations = AppLocalizations.of(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(localizations.search),
        trailing: GestureDetector(
          onTap: () => _showFilterSheet(context),
          child: const Icon(CupertinoIcons.slider_horizontal_3),
        ),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.all(AppConstants.defaultPadding),
              child: CustomTextField(
                controller: _searchController,
                placeholder: localizations.searchProducts,
                prefixIcon: const Icon(
                  CupertinoIcons.search,
                  color: AppColors.textSecondary,
                ),
                suffix: _searchController.text.isNotEmpty
                    ? GestureDetector(
                        onTap: () {
                          _searchController.clear();
                          productProvider.setSearchQuery('');
                        },
                        child: const Icon(
                          CupertinoIcons.clear_circled_solid,
                          color: AppColors.textSecondary,
                        ),
                      )
                    : null,
                onChanged: (value) {
                  productProvider.setSearchQuery(value);
                  setState(() {});
                },
              ),
            ),
            Expanded(
              child: Obx(() {
                final products = productProvider.filteredProducts;
                
                if (products.isEmpty) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          CupertinoIcons.search,
                          size: 80,
                          color: AppColors.textLight,
                        ),
                        const SizedBox(height: AppConstants.defaultPadding),
                        Text(
                          'لا توجد نتائج',
                          style: AppTextStyles.h3,
                        ),
                      ],
                    ),
                  );
                }

                return GridView.builder(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.defaultPadding,
                  ),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.7,
                    crossAxisSpacing: AppConstants.defaultPadding,
                    mainAxisSpacing: AppConstants.defaultPadding,
                  ),
                  itemCount: products.length,
                  itemBuilder: (context, index) {
                    return ProductCard(product: products[index]);
                  },
                );
              }),
            ),
          ],
        ),
      ),
    );
  }
}
