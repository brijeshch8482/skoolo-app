import 'package:flutter/material.dart';

class HomeCategory {
  final String title;
  final IconData icon;
  final Color iconBg;
  final int? badge;
  final VoidCallback onTap;

  HomeCategory({
    required this.title,
    required this.icon,
    required this.iconBg,
    this.badge,
    required this.onTap,
  });
}
