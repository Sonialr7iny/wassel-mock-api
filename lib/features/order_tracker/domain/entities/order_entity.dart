import 'package:order_tracker_app/features/order_tracker/domain/entities/timeline_entity.dart';

import 'item_entity.dart';
import 'order_status.dart';

class OrderEntity {
  final String id;
  final String customerName;
  final String phoneNumber;
  final int total;
  final String currency;
  final int deliveryFee;
  final DateTime createdAt;
  final String address;
  final List<ItemEntity> items;
  final List<TimelineEntity> timeline;
  final OrderStatus status;

  const OrderEntity({
    required this.id,
    required this.customerName,
    required this.phoneNumber,
    required this.total,
    required this.currency,
    required this.deliveryFee,
    required this.createdAt,
    required this.address,
    required this.items,
    required this.timeline,
    required this.status,
  });
}
