import 'package:flutter/material.dart';
import 'package:order_tracker_app/features/order_tracker/domain/entities/order_entity.dart';
import 'package:intl/intl.dart';
import 'package:order_tracker_app/features/order_tracker/presentation/widgets/order_status_badge.dart';

import '../../../../core/navigation/app_routes.dart';
import 'order_info.dart';

class OrderCard extends StatelessWidget {
  final OrderEntity order;
  const OrderCard({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final dateFormat = DateFormat('d MMM yyyy', 'ar');
    final priceFormat = NumberFormat.decimalPattern('ar');
    return InkWell(
      onTap: () {
        Navigator.pushNamed(context, AppRoutes.orderDetails, arguments: order);
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: Color(0xFFFFFFFF),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            OrderStatusBadge(status: order.status),
            const SizedBox(height: 12),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Color(0xFFF9FAFB),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.grey[300]!, width: 1),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: OrderInfo(title: 'رقم الطلب', subtitle: order.id),
                  ),
                  Expanded(
                    child: OrderInfo(
                      title: 'الإجمالي',
                      subtitle: '${priceFormat.format(order.total)}ر.ي',
                    ),
                  ),
                  Expanded(
                    child: OrderInfo(
                      title: 'تاريخ الطلب',
                      subtitle: dateFormat.format(order.createdAt.toLocal()),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }
}
