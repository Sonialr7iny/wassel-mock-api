// import 'dart:convert';

import 'package:order_tracker_app/features/order_tracker/data/models/timeline_model.dart';
import 'package:order_tracker_app/features/order_tracker/domain/entities/order_entity.dart';
import 'package:order_tracker_app/features/order_tracker/domain/entities/order_status.dart';

import 'order_item_model.dart';

class OrderModel extends OrderEntity {
  const OrderModel({
    required super.id,
    required super.customerName,
    required super.phoneNumber,
    required super.total,
    required super.currency,
    required super.deliveryFee,
    required super.createdAt,
    required super.address,
    required super.items,
    required super.timeline,
    required super.status,
  });

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      id: json['id'] as String,
      customerName: json['customer'] as String,
      phoneNumber: json['phone'] as String,
      total: json['total'] as int,
      currency: json['currency'] as String,
      deliveryFee: json['delivery_fee'] as int,
      createdAt: DateTime.parse(json['created_at'] as String),
      address: json['address'] as String,
      items: (json['items'] as List)
          .map((item) => OrderItemModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      timeline: (json['timeline'] as List)
          .map((item) => TimelineModel.fromJson(item as Map<String, dynamic>))
          .toList(),
      status: _parseStatus(json['status'] as String),
    );
  }

  static OrderStatus _parseStatus(String status) {
    return switch (status) {
      'new' => OrderStatus.newOrder,
      'on_the_way' => OrderStatus.onTheWay,
      'delivered' => OrderStatus.delivered,
      _ => throw FormatException('Invalid status: $status'),
    };
  }

  static String _statusToJson(OrderStatus status) {
    return switch (status) {
      OrderStatus.newOrder => 'new',
      OrderStatus.onTheWay => 'on_the_way',
      OrderStatus.delivered => 'delivered',
    };
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'customer': customerName,
      'phone': phoneNumber,
      'total': total,
      'currency': currency,
      'delivery_fee': deliveryFee,
      'created_at': createdAt.toIso8601String(),
      'address': address,
      'items': items
          .map(
            (item) => {'name': item.name, 'qty': item.qty, 'price': item.price},
          )
          .toList(),
      'timeline': timeline
          .map((item) => {'step': item.step, 'at': item.at.toIso8601String()})
          .toList(),
      'status': _statusToJson(status),
    };
  }
}
