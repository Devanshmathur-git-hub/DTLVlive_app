import 'package:flutter/material.dart';

class CategoryModel {
  final String name;
  final int count;
  final Color color;
  final IconData icon;

  const CategoryModel({
    required this.name,
    required this.count,
    required this.color,
    required this.icon,
  });
}
