import 'package:flutter/material.dart';

class CategoryStyle {
  static Color color(String category) {
    switch (category.toLowerCase()) {
      case "food & drink":
        return Colors.red;

      case "retail":
        return Colors.blue;

      case "transport":
        return Colors.orange;

      case "healthcare":
        return Colors.green;

      case "tourism":
        return Colors.purple;

      case "municipality":
        return Colors.grey;

      default:
        return Colors.black;
    }
  }

  static IconData icon(String category) {
    switch (category.toLowerCase()) {
      case "food & drink":
        return Icons.restaurant;

      case "retail":
        return Icons.shopping_bag;

      case "transport":
        return Icons.directions_bus;

      case "healthcare":
        return Icons.local_hospital;

      case "tourism":
        return Icons.hotel;

      case "municipality":
        return Icons.account_balance;

      default:
        return Icons.location_on;
    }
  }
}
