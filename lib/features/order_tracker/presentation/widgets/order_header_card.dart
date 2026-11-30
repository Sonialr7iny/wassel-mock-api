import 'package:flutter/material.dart';
import 'package:order_tracker_app/features/order_tracker/presentation/widgets/order_status_badge.dart';

import '../../domain/entities/order_entity.dart';
import '../../domain/entities/order_status.dart';

class OrderHeaderCard extends StatelessWidget {
  final OrderEntity order;
  final OrderStatus status;
  const OrderHeaderCard({super.key, required this.order, required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Column(
            children: [
              Text(
                'رقم الطلب',
                style: TextStyle(
                  color: Color(0xFF6B7280),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                order.id,
                style: TextStyle(
                  color: Color(0xFF1F2937),
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          const Spacer(),
          OrderStatusBadge(status: order.status),
        ],
      ),
    );
  }
}
