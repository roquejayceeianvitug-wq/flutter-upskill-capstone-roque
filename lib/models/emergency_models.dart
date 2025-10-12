import 'package:flutter/material.dart';

// ================== EMERGENCY CATEGORY MODEL ==================
class EmergencyCategory {
  final String name;
  final IconData icon;
  final Color color;
  final int itemCount;

  const EmergencyCategory({
    required this.name,
    required this.icon,
    required this.color,
    required this.itemCount,
  });
}

// ================== EMERGENCY RESOURCE MODEL ==================
class EmergencyResource {
  final String name;
  final String contact;
  final String description;
  final bool isAvailable;

  const EmergencyResource({
    required this.name,
    required this.contact,
    required this.description,
    required this.isAvailable,
  });
}
