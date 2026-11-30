import 'package:order_tracker_app/features/order_tracker/domain/entities/orders_result.dart';

abstract class OrderRepository {
  Future<OrdersResult> getOrders();
}
