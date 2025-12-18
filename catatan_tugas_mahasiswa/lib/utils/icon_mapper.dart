import 'package:flutter/material.dart';

IconData getCategoryIcon(String category) {
  switch (category) {
    case 'Kuliah':
      return Icons.school;
    case 'Organisasi':
      return Icons.groups;
    case 'Pribadi':
      return Icons.person;
    case 'Lain-lain':
    default:
      return Icons.assignment;
  }
}