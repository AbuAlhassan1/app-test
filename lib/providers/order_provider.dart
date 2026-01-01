import 'package:get/get.dart';
import 'package:uuid/uuid.dart';
import '../models/order.dart';
import '../models/cart_item.dart';

class OrderProvider extends GetxController {
  final RxList<Order> _orders = <Order>[].obs;
  final Uuid _uuid = const Uuid();

  List<Order> get orders => _orders;

  Order createOrder({
    required String userId,
    required List<CartItem> items,
    required double subtotal,
    required double shippingCost,
    required double total,
    required PaymentMethod paymentMethod,
    required String shippingAddress,
  }) {
    final order = Order(
      id: _uuid.v4(),
      userId: userId,
      items: items,
      subtotal: subtotal,
      shippingCost: shippingCost,
      total: total,
      status: OrderStatus.pending,
      paymentMethod: paymentMethod,
      shippingAddress: shippingAddress,
      createdAt: DateTime.now(),
    );

    _orders.insert(0, order);
    return order;
  }

  Order? getOrderById(String orderId) {
    try {
      return _orders.firstWhere((order) => order.id == orderId);
    } catch (e) {
      return null;
    }
  }

  List<Order> getUserOrders(String userId) {
    return _orders.where((order) => order.userId == userId).toList();
  }

  void updateOrderStatus(String orderId, OrderStatus status) {
    final index = _orders.indexWhere((order) => order.id == orderId);
    if (index >= 0) {
      _orders[index] = _orders[index].copyWith(
        status: status,
        updatedAt: DateTime.now(),
      );
    }
  }

  void cancelOrder(String orderId) {
    updateOrderStatus(orderId, OrderStatus.cancelled);
  }
}
