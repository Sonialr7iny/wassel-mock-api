import 'package:order_tracker_app/features/order_tracker/domain/entities/order_entity.dart';

class OrdersResult {
  final List<OrderEntity> orders;
  final bool isStale;
  final DateTime? lastUpdated;

  const OrdersResult({
    required this.orders,
    required this.isStale,
    required this.lastUpdated,
  });
}
