import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class ShipmentStatus {
  final String title; // المعروض
  final String? status; // الموجود في Firestore
  final IconData icon;
  final Color color;

  const ShipmentStatus({
    required this.title,
    required this.status,
    required this.icon,
    required this.color,
  });
}

/// كل الحالات في مكان واحد فقط
const shipmentStatuses = [
  ShipmentStatus(
    title: 'الشحنات الكلية',
    status: null, // 👈 لا فلترة
    icon: CupertinoIcons.cube_box,
    color: Colors.deepOrange,
  ),
  ShipmentStatus(
    title: 'الشحنات المكتملة',
    status: 'مكتملة',
    icon: CupertinoIcons.check_mark_circled,
    color: Colors.green,
  ),
  ShipmentStatus(
    title: 'الشحنات الجاهزة للسحب',
    status: 'جاهزة للسحب',
    icon: CupertinoIcons.money_dollar,
    color: Colors.blue,
  ),
  ShipmentStatus(
    title: 'الشحنات المقبولة',
    status: 'تم القبول',
    icon: CupertinoIcons.arrow_uturn_left,
    color: Colors.purple,
  ),
  ShipmentStatus(
    title: 'قيد الانتظار',
    status: 'قيد الانتظار',
    icon: CupertinoIcons.clock,
    color: Colors.orange,
  ),
  ShipmentStatus(
    title: 'الشحنات في الطريق',
    status: 'في الطريق',
    icon: CupertinoIcons.car,
    color: Colors.teal,
  ),
  ShipmentStatus(
    title: 'الشحنات في المخزن',
    status: 'في المخزن',
    icon: CupertinoIcons.archivebox,
    color: Colors.grey,
  ),
  ShipmentStatus(
    title: 'الشحنات الملغية',
    status: 'ألغيت',
    icon: CupertinoIcons.xmark_circle,
    color: Colors.red,
  ),
  ShipmentStatus(
    title: 'الشحنات الراجعة',
    status: 'راجعة',
    icon: CupertinoIcons.arrow_uturn_left,
    color: Colors.purple,
  ),
];
