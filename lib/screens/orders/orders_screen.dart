import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../config/constants.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/order_provider.dart';
import '../../providers/auth_provider.dart';
import '../../models/order.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final orderProvider = Get.find<OrderProvider>();
    final authProvider = Get.find<AuthProvider>();
    final localizations = AppLocalizations.of(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(localizations.myOrders),
      ),
      child: SafeArea(
        child: Obx(() {
          if (!authProvider.isAuthenticated) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.doc_text,
                    size: 80,
                    color: AppColors.textLight,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  Text(
                    'يجب تسجيل الدخول',
                    style: AppTextStyles.h3,
                  ),
                ],
              ),
            );
          }

          final orders = orderProvider.getUserOrders(authProvider.currentUser!.id);

          if (orders.isEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    CupertinoIcons.doc_text,
                    size: 80,
                    color: AppColors.textLight,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  Text(
                    'لا توجد طلبات',
                    style: AppTextStyles.h3,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'لم تقم بإنشاء أي طلبات بعد',
                    style: AppTextStyles.body2,
                  ),
                ],
              ),
            );
          }

          return ListView.builder(
            padding: const EdgeInsets.all(AppConstants.defaultPadding),
            itemCount: orders.length,
            itemBuilder: (context, index) {
              final order = orders[index];
              return Container(
                margin: const EdgeInsets.only(bottom: AppConstants.defaultPadding),
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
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
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${localizations.orderNumber}: ${order.id.substring(0, 8)}',
                          style: AppTextStyles.body1.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        _buildStatusChip(order.status, localizations),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Text(
                      localizations.formatDate(order.createdAt),
                      style: AppTextStyles.caption,
                    ),
                    Container(
                      height: 1,
                      color: AppColors.divider,
                      margin: const EdgeInsets.symmetric(vertical: 12),
                    ),
                    Text(
                      '${order.items.length} منتج',
                      style: AppTextStyles.body2,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      '${localizations.total}: ${localizations.formatPrice(order.total)}',
                      style: AppTextStyles.price,
                    ),
                  ],
                ),
              );
            },
          );
        }),
      ),
    );
  }

  Widget _buildStatusChip(OrderStatus status, AppLocalizations localizations) {
    Color color;
    String text;

    switch (status) {
      case OrderStatus.pending:
        color = AppColors.warning;
        text = localizations.pending;
        break;
      case OrderStatus.processing:
        color = AppColors.secondary;
        text = localizations.processing;
        break;
      case OrderStatus.shipped:
        color = AppColors.primary;
        text = localizations.shipped;
        break;
      case OrderStatus.delivered:
        color = AppColors.success;
        text = localizations.delivered;
        break;
      case OrderStatus.cancelled:
        color = AppColors.error;
        text = localizations.cancelled;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(AppConstants.smallBorderRadius),
      ),
      child: Text(
        text,
        style: AppTextStyles.caption.copyWith(
          color: color,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}
