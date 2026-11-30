import 'package:flutter/material.dart';
import 'package:order_tracker_app/features/order_tracker/presentation/screens/order_detail_screen.dart';

import '../../features/order_tracker/domain/entities/order_entity.dart';
import '../../features/order_tracker/presentation/screens/order_tracker_screen.dart';
import 'app_routes.dart';

class AppRouter {
  static Route<dynamic> generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case AppRoutes.orders:
        return MaterialPageRoute(
          builder: (_) => const OrderTrackerScreen(),
          settings: settings,
        );

      case AppRoutes.orderDetails:
        final arguments = settings.arguments;
        if (arguments is! OrderEntity) {
          return _errorRoute();
        }
        return MaterialPageRoute(
          builder: (_) => OrderDetailScreen(order: arguments),
          settings: settings,
        );
      default:
        return _errorRoute();
    }
  }

  static Route<dynamic> _errorRoute() {
    return MaterialPageRoute(
      builder: (_) => Scaffold(
        appBar: AppBar(title: const Text('Error')),
        body: const Center(child: Text('Something went wrong')),
      ),
    );
  }
}
