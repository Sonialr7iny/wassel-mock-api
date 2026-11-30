import 'package:order_tracker_app/features/order_tracker/domain/entities/item_entity.dart';

class OrderItemModel extends ItemEntity {
  const OrderItemModel({
    required super.name,
    required super.qty,
    required super.price,
  });

  factory OrderItemModel.fromJson(Map<String, dynamic> json) {
    return OrderItemModel(
      name: json['name'] as String,
      qty: json['qty'] as int,
      price: json['price'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {'name': name, 'qty': qty, 'price': price};
  }
}
