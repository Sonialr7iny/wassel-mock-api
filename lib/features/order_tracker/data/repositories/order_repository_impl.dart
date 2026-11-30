import 'package:order_tracker_app/features/order_tracker/domain/entities/orders_result.dart';

import 'Package:flutter/foundation.dart';
import '../../domain/repositories/order_repository.dart';
import '../data_source/order_local_data_source.dart';
import '../data_source/order_remote_data_source.dart';

class OrderRepositoryImpl implements OrderRepository {
  final OrderLocalDataSource localDataSource;
  final OrderRemoteDataSource remoteDataSource;

  OrderRepositoryImpl(this.localDataSource, this.remoteDataSource);

  @override
  Future<OrdersResult> getOrders() async {
    try {
      final orders = await remoteDataSource.getOrders();
      final lastUpdated = DateTime.now();
      try {
        await localDataSource.cacheOrders(orders);
      } catch (e, stackTrace) {
        debugPrint('Error caching orders: $e');
        debugPrintStack(stackTrace: stackTrace);
      }
      return OrdersResult(
        orders: orders,
        isStale: false,
        lastUpdated: lastUpdated,
      );
    } catch (e, stackTrace) {
      debugPrint('Error getting orders: $e');
      debugPrintStack(stackTrace: stackTrace);
      final cachedOrders = await localDataSource.getCacheOrders();
      if (cachedOrders != null) {
        final lastUpdated = await localDataSource.getLastUpdated();
        return OrdersResult(
          orders: cachedOrders,
          isStale: true,
          lastUpdated: lastUpdated,
        );
      }
      rethrow;
    }
  }
}
