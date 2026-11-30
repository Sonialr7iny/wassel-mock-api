import 'package:flutter/material.dart';
import 'package:order_tracker_app/features/order_tracker/presentation/widgets/order_item_card.dart';

import '../../domain/entities/order_entity.dart';
import '../widgets/order_address_card.dart';
import '../widgets/order_header_card.dart';
import '../widgets/order_timeline.dart';

class OrderDetailScreen extends StatelessWidget {
  final OrderEntity order;
  const OrderDetailScreen({super.key, required this.order});

  static String routeName = '/order_detail';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF5F6F8),
      appBar: AppBar(
        title: const Text(
          'تفاصيل الطلب',
          style: TextStyle(
            color: Colors.black,
            fontSize: 18,
            fontWeight: FontWeight.w600,
          ),
        ),

        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: Padding(
          padding: const EdgeInsets.all(10.0),
          child: CircleAvatar(
            foregroundColor: Colors.white,
            backgroundColor: Colors.orange.shade800,
            child: IconButton(
              padding: EdgeInsets.zero,
              alignment: Alignment.center,
              onPressed: () => Navigator.pop(context),
              icon: const Icon(
                Icons.arrow_back_ios_new,
                color: Colors.white,
                size: 18,
              ),
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            children: [
              OrderHeaderCard(order: order, status: order.status),
              const SizedBox(height: 12),
              OrderTimeline(order: order),
              const SizedBox(height: 12),
              OrderItemCard(items: order.items),
              const SizedBox(height: 12),
              OrderAddressCard(order: order),
            ],
          ),
        ),
      ),
    );
  }
}
