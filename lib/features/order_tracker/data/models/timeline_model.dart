import 'package:order_tracker_app/features/order_tracker/domain/entities/timeline_entity.dart';

class TimelineModel extends TimelineEntity {
  const TimelineModel({required super.step, required super.at});

  factory TimelineModel.fromJson(Map<String, dynamic> json) {
    return TimelineModel(
      step: json['step'] as String,
      at: DateTime.parse(json['at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {'step': step, 'at': at.toIso8601String()};
  }
}
