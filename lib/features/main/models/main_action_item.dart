import 'package:flutter/material.dart';

class MainActionItem {
  const MainActionItem({
    required this.title,
    required this.icon,
    required this.onTap,
    this.subtitle,
    this.isPrimary = false,
  });

  final String title;
  final String? subtitle;
  final IconData icon;
  final VoidCallback onTap;
  final bool isPrimary;
}
