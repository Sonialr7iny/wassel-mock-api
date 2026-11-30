import 'package:timeline_tile/timeline_tile.dart';
import 'package:flutter/material.dart';

class OrderTimelineTile extends StatelessWidget {
  final String title;
  final String time;
  final IconData icon;

  final bool isLast;
  final bool isFirst;
  final bool isCompleted;
  final bool isNextCompleted;

  const OrderTimelineTile({
    super.key,
    required this.title,
    required this.time,
    required this.icon,
    required this.isLast,
    required this.isFirst,
    required this.isCompleted,
    required this.isNextCompleted,
  });

  @override
  Widget build(BuildContext context) {
    final activeColor = Colors.orange.shade800;
    final inactiveColor = Colors.grey.shade400;

    return TimelineTile(
      alignment: TimelineAlign.start,
      isFirst: isFirst,
      isLast: isLast,
      indicatorStyle: IndicatorStyle(
        width: 40,
        height: 40,
        color: Colors.orange.shade800,
        padding: const EdgeInsets.symmetric(vertical: 6),
        indicator: CircleAvatar(
          backgroundColor: isCompleted ? activeColor : inactiveColor,
          child: Icon(
            icon,
            color: isCompleted ? Colors.white : Colors.grey.shade600,
            size: 22,
          ),
        ),
      ),
      beforeLineStyle: LineStyle(
        color: isCompleted ? activeColor : inactiveColor,
        thickness: 2,
      ),
      afterLineStyle: LineStyle(
        color: isNextCompleted ? activeColor : inactiveColor,
        thickness: 2,
      ),
      endChild: Padding(
        padding: EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isCompleted ? Color(0xFF1F2937) : Color(0xFF6B7280),
              ),
            ),
            const SizedBox(height: 6),
            Text(
              time,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w500,
                color: Color(0xFF6B7280),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
