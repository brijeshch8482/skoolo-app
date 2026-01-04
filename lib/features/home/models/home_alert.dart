import 'package:flutter/material.dart';
import 'alert_type.dart';

class HomeAlert {
  final String id;
  final AlertType type;
  final String title;
  final String subtitle;
  final Map<String, dynamic> meta;
  final int priority; // 🔥 HIGH = 3, LOW = 1

  HomeAlert({
    required this.id,
    required this.type,
    required this.title,
    required this.subtitle,
    required this.meta,
    required this.priority,
  });
}
