import 'package:flutter/material.dart';

class ShipmentHelpers {
  /// null = كل الشحنات
  static const Map<String, String?> statusMap = {
    'الشحنات الكلية': null,
    'الشحنات المكتملة': 'مكتملة',
    'الشحنات الجاهزة للسحب': 'جاهزة للسحب',
    'قيد الانتظار': 'قيد الانتظار',
    'الشحنات في الطريق': 'في الطريق',
    'الشحنات في المخزن': 'في المخزن',
    'الشحنات الملغية': 'ألغيت',
    'الشحنات الراجعة': 'راجعة',
    'الشحنات المقبولة': 'تم القبول',
  };

  static Color statusColor(String? status) {
    switch (status) {
      case 'مكتملة':
        return Colors.green;
      case 'في الطريق':
        return Colors.orange;
      case 'راجعة':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }
}
