import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'app_text.dart';

class ShipmentOrderCard extends StatelessWidget {
  final Map<String, dynamic> order;
  final VoidCallback onTap;

  const ShipmentOrderCard({
    super.key,
    required this.order,
    required this.onTap,
  });
  Color getStatusColor(String status) {
    switch (status) {
      case 'مكتملة':
        return Colors.green;
      case 'في الطريق':
        return Colors.orange;
      case 'راجعة':
        return Colors.red;
      case 'في المخزن':
        return Colors.blue;
      case 'قيد الانتظار': // أضفناها هنا
        return Colors.grey.shade700;
      case 'ألغيت':
        return Colors.redAccent;
      default:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0, end: 1),
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeOut,
      builder: (context, value, child) {
        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(0, (1 - value) * 20),
            child: child,
          ),
        );
      },
      child: Card(
        margin: const EdgeInsets.only(bottom: 16),
        elevation: 4,
        shadowColor: Colors.orangeAccent.withOpacity(0.3),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        color: Colors.orangeAccent.withOpacity(0.6),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// رقم الشحنة + الحالة
              Row(
                children: [
                  AppText(
                    text: order['shipmentId'] ?? '',
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  const Spacer(),
                  AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    transitionBuilder: (child, animation) =>
                        ScaleTransition(scale: animation, child: child),
                    child: Container(
                      key: ValueKey(order['status']),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: getStatusColor(order['status']).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: AppText(
                        text: order['status'] ?? '',
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: getStatusColor(order['status']),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 12),

              /// اسم المنتج
              _infoRow(Icons.shop, order['productName'] ?? ''),

              const SizedBox(height: 6),

              /// المنطقة
              _infoRow(CupertinoIcons.location_solid, order['area'] ?? ''),

              const SizedBox(height: 12),

              /// السعر + التاريخ
              Row(
                children: [
                  AppText(
                    text: '${order['amount'] ?? 0} د.ل',
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepOrange,
                  ),
                  const Spacer(),
                  Row(
                    children: [
                      const Icon(
                        CupertinoIcons.calendar,
                        size: 16,
                        color: Colors.deepOrange,
                      ),
                      const SizedBox(width: 4),
                      AppText(
                        text: order['createdAt'] != null
                            ? (order['createdAt']).toDate().toString().split(
                                ' ',
                              )[0]
                            : '',
                        fontSize: 14,
                        color: Colors.deepOrange,
                      ),
                    ],
                  ),
                ],
              ),

              const SizedBox(height: 16),

              /// زر التفاصيل
              Align(
                alignment: Alignment.centerRight,
                child: GestureDetector(
                  onTap: onTap,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 180),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 22,
                      vertical: 12,
                    ),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFFFF8140), Color(0xFFFF5722)],
                      ),
                      borderRadius: BorderRadius.circular(14),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.deepOrange.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: const AppText(
                      text: 'تفاصيل الشحنة',
                      color: Colors.white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Colors.black54),
        const SizedBox(width: 6),
        Expanded(
          child: AppText(
            text: text,
            fontSize: 20,
            color: Colors.black54,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }
}
