import 'package:equatable/equatable.dart';

import '../../domain/entities/order_entity.dart';

abstract class OrderState extends Equatable {
  const OrderState();

  @override
  List<Object> get props => [];
}

class OrderInitial extends OrderState {
  const OrderInitial();
}

class OrderLoading extends OrderState {
  const OrderLoading();
}

class OrderLoaded extends OrderState {
  final List<OrderEntity> orders;
  final bool isStale;
  final DateTime? lastUpdated;
  final bool isRefreshing;
  const OrderLoaded({
    required this.orders,
    required this.isStale,
    required this.lastUpdated,
    this.isRefreshing = false,
  });

  OrderLoaded copyWith({bool? isStale, bool? isRefreshing}) {
    return OrderLoaded(
      orders: orders,
      isStale: isStale ?? this.isStale,
      lastUpdated: lastUpdated,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }

  @override
  List<Object> get props => [orders, isStale, ?lastUpdated, isRefreshing];
}

class OrderError extends OrderState {
  final String message;
  const OrderError(this.message);
  @override
  List<Object> get props => [message];
}
