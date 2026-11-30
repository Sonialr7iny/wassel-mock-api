import 'package:flutter/material.dart';
import 'package:flutter_lucide/flutter_lucide.dart';
import 'package:intl/intl.dart';
import 'package:order_tracker_app/features/order_tracker/domain/entities/order_entity.dart';
import 'package:order_tracker_app/features/order_tracker/domain/entities/order_status.dart';

import 'order_timeline_tile.dart';

class OrderTimeline extends StatelessWidget {
  final OrderEntity order;

  const OrderTimeline({super.key, required this.order});

  @override
  Widget build(BuildContext context) {
    final steps = [
      (title: 'استلمنا الطلب', icon: LucideIcons.clipboard_check),
      (title: 'خرج مع المندوب', icon: LucideIcons.truck),
      (title: 'تم التوصيل', icon: LucideIcons.package_check),
    ];
    final currentStep = switch (order.status) {
      OrderStatus.newOrder => 0,
      OrderStatus.onTheWay => 1,
      OrderStatus.delivered => 2,
    };
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,

        children: [
          const Text(
            'مراحل التوصيل',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1F2937),
            ),
          ),
          const SizedBox(height: 12),
          ...List.generate(steps.length, (index) {
            final step = steps[index];
            return OrderTimelineTile(
              title: step.title,
              time: getStepTime(step.title),
              icon: step.icon,
              isLast: index == steps.length - 1,
              isFirst: index == 0,
              isCompleted: index <= currentStep,
              isNextCompleted: index < currentStep,
            );
          }),
        ],
      ),
    );
  }

  String getStepTime(String title) {
    for (final event in order.timeline) {
      if (event.step == title) {
        return DateFormat('d MMM - h:mm a', 'ar').format(event.at.toLocal());
      }
    }
    return 'قيد الانتظار';
  }
}
