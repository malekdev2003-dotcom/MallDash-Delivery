import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../Widgets/app_text.dart';

class ShipmentCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final int count;
  final VoidCallback onTap;

  const ShipmentCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.count,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [Colors.orange, Colors.orangeAccent.withOpacity(0.6)],
            begin: Alignment.bottomLeft,
            end: Alignment.topRight,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          textDirection: TextDirection.rtl,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              textDirection: TextDirection.rtl,
              children: [
                Icon(icon, color: color, size: 32),

                const SizedBox(width: 12),
                Expanded(
                  child: AppText(
                    text: title,
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Icon(CupertinoIcons.chevron_back),
              ],
            ),
            const SizedBox(height: 6),
            AppText(text: '$count شحنة'),
          ],
        ),
      ),
    );
  }
}
