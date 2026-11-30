import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';

import '../models/order_model.dart';

class OrderLocalDataSource {
  final SharedPreferences prefs;

  OrderLocalDataSource(this.prefs);

  static const String _cacheKey = 'cache_orders';

  Future<void> cacheOrders(List<OrderModel> orders) async {
    final data = {
      'orders': orders.map((order) => order.toJson()).toList(),
      'last_updated': DateTime.now().toIso8601String(),
    };
    await prefs.setString(_cacheKey, jsonEncode(data));
  }

  Future<List<OrderModel>?> getCacheOrders() async {
    final cachedData = prefs.getString(_cacheKey);
    if (cachedData == null) return null;

    final json = jsonDecode(cachedData) as Map<String, dynamic>;

    return (json['orders'] as List)
        .map((item) => OrderModel.fromJson(item as Map<String, dynamic>))
        .toList();
  }

  Future<DateTime?> getLastUpdated() async {
    final cachedData = prefs.getString(_cacheKey);
    if (cachedData == null) return null;

    final json = jsonDecode(cachedData) as Map<String, dynamic>;

    return DateTime.parse(json['last_updated'] as String);
  }
}
