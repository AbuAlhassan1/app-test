import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import '../../config/constants.dart';
import '../../l10n/app_localizations.dart';
import '../../providers/cart_provider.dart';
import '../../providers/order_provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/locale_provider.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';
import '../../models/order.dart';

class CheckoutScreen extends StatefulWidget {
  const CheckoutScreen({super.key});

  @override
  State<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends State<CheckoutScreen> {
  final _addressController = TextEditingController();
  PaymentMethod _selectedPaymentMethod = PaymentMethod.cashOnDelivery;

  @override
  void initState() {
    super.initState();
    final authProvider = Get.find<AuthProvider>();
    if (authProvider.currentUser?.address != null) {
      _addressController.text = authProvider.currentUser!.address!;
    }
  }

  @override
  void dispose() {
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _placeOrder() async {
    final localizations = AppLocalizations.of(context);
    
    if (_addressController.text.isEmpty) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: Text(localizations.checkout),
          content: const Text('الرجاء إدخال عنوان الشحن'),
          actions: [
            CupertinoDialogAction(
              child: Text(localizations.done),
              onPressed: () => Navigator.of(context).pop(),
            ),
          ],
        ),
      );
      return;
    }

    final cartProvider = Get.find<CartProvider>();
    final orderProvider = Get.find<OrderProvider>();
    final authProvider = Get.find<AuthProvider>();

    final order = orderProvider.createOrder(
      userId: authProvider.currentUser!.id,
      items: List.from(cartProvider.items),
      subtotal: cartProvider.subtotal,
      shippingCost: cartProvider.shippingCost,
      total: cartProvider.total,
      paymentMethod: _selectedPaymentMethod,
      shippingAddress: _addressController.text,
    );

    cartProvider.clear();

    if (mounted) {
      showCupertinoDialog(
        context: context,
        builder: (context) => CupertinoAlertDialog(
          title: const Text('تم تأكيد الطلب'),
          content: Text('رقم الطلب: ${order.id.substring(0, 8)}'),
          actions: [
            CupertinoDialogAction(
              child: Text(localizations.done),
              onPressed: () {
                Navigator.of(context).pop();
                Get.back();
                Get.back();
              },
            ),
          ],
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cartProvider = Get.find<CartProvider>();
    final localeProvider = Get.find<LocaleProvider>();
    final localizations = AppLocalizations.of(context);

    return CupertinoPageScaffold(
      navigationBar: CupertinoNavigationBar(
        middle: Text(localizations.checkout),
      ),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.all(AppConstants.defaultPadding),
                children: [
                  Text(
                    localizations.shippingAddress,
                    style: AppTextStyles.h3,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  CustomTextField(
                    controller: _addressController,
                    placeholder: localizations.address,
                    maxLines: 3,
                    prefixIcon: const Icon(
                      CupertinoIcons.location,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: AppConstants.largePadding),
                  Text(
                    localizations.paymentMethod,
                    style: AppTextStyles.h3,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  _buildPaymentMethodOption(
                    PaymentMethod.cashOnDelivery,
                    localizations.cashOnDelivery,
                    CupertinoIcons.money_dollar,
                  ),
                  const SizedBox(height: 12),
                  _buildPaymentMethodOption(
                    PaymentMethod.creditCard,
                    localizations.creditCard,
                    CupertinoIcons.creditcard,
                  ),
                  const SizedBox(height: 12),
                  _buildPaymentMethodOption(
                    PaymentMethod.bankTransfer,
                    localizations.bankTransfer,
                    CupertinoIcons.building_2_fill,
                  ),
                  const SizedBox(height: AppConstants.largePadding),
                  Text(
                    localizations.orderSummary,
                    style: AppTextStyles.h3,
                  ),
                  const SizedBox(height: AppConstants.defaultPadding),
                  Container(
                    padding: const EdgeInsets.all(AppConstants.defaultPadding),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceSecondary,
                      borderRadius: BorderRadius.circular(
                        AppConstants.borderRadius,
                      ),
                    ),
                    child: Column(
                      children: [
                        ...cartProvider.items.map((item) {
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text(
                                    '${localeProvider.isArabic ? item.product.nameAr : item.product.nameEn} x${item.quantity}',
                                    style: AppTextStyles.body2,
                                  ),
                                ),
                                Text(
                                  localizations.formatPrice(item.totalPrice),
                                  style: AppTextStyles.body1.copyWith(
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          );
                        }),
                        Container(
                          height: 1,
                          color: AppColors.divider,
                          margin: const EdgeInsets.symmetric(vertical: 12),
                        ),
                        _buildSummaryRow(
                          localizations.subtotal,
                          localizations.formatPrice(cartProvider.subtotal),
                        ),
                        const SizedBox(height: 8),
                        _buildSummaryRow(
                          localizations.shipping,
                          cartProvider.shippingCost == 0
                              ? localizations.free
                              : localizations.formatPrice(
                                  cartProvider.shippingCost),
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
              child: CustomButton(
                text: localizations.placeOrder,
                onPressed: _placeOrder,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPaymentMethodOption(
    PaymentMethod method,
    String title,
    IconData icon,
  ) {
    final isSelected = _selectedPaymentMethod == method;
    return GestureDetector(
      onTap: () {
        setState(() {
          _selectedPaymentMethod = method;
        });
      },
      child: Container(
        padding: const EdgeInsets.all(AppConstants.defaultPadding),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primary.withOpacity(0.1)
              : AppColors.surfaceSecondary,
          border: Border.all(
            color: isSelected ? AppColors.primary : AppColors.border,
            width: 2,
          ),
          borderRadius: BorderRadius.circular(AppConstants.borderRadius),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: isSelected ? AppColors.primary : AppColors.textSecondary,
            ),
            const SizedBox(width: AppConstants.defaultPadding),
            Expanded(
              child: Text(
                title,
                style: AppTextStyles.body1.copyWith(
                  color: isSelected ? AppColors.primary : AppColors.textPrimary,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                ),
              ),
            ),
            if (isSelected)
              Icon(
                CupertinoIcons.check_mark_circled_solid,
                color: AppColors.primary,
              ),
          ],
        ),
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
              ? AppTextStyles.body1.copyWith(fontWeight: FontWeight.bold)
              : AppTextStyles.body2,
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
