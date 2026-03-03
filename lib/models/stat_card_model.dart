import 'package:flutter/material.dart';

class StatCardModel {
  final String title;
  final String value;
  final String subtitle;
  final IconData icon;
  final Color accentColor;
  final Color accentLightColor;

  const StatCardModel({
    required this.title,
    required this.value,
    required this.subtitle,
    required this.icon,
    required this.accentColor,
    required this.accentLightColor,
  });
}
