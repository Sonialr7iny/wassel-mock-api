import 'dart:convert';

import 'package:order_tracker_app/core/networking/dio_client.dart';
import 'package:order_tracker_app/features/order_tracker/data/models/order_model.dart';

import '../../../../core/networking/api_constants.dart';

class OrderRemoteDataSource {
  final DioClient dioClient;

  OrderRemoteDataSource(this.dioClient);

  Future<List<OrderModel>> getOrders() async {
    final response = await dioClient.dio.get(ApiConstants.ordersUrl);

    final data = response.data is String
        ? jsonDecode(response.data as String)
        : response.data;
    final json = data as Map<String, dynamic>;
    return (json['orders'] as List)
        .map((item) => OrderModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }
}
