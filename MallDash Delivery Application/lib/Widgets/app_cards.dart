import 'package:flutter/material.dart';
import '../Widgets/app_text.dart';

class AppCard extends StatefulWidget {
  final Widget leading;
  final String title;
  final VoidCallback? onTap;

  const AppCard({
    super.key,
    required this.leading,
    required this.title,
    this.onTap,
  });

  @override
  State<AppCard> createState() => _AppDeliveryCardState();
}

class _AppDeliveryCardState extends State<AppCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      borderRadius: BorderRadius.circular(20),
      elevation: 3,
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: widget.onTap,
        onHighlightChanged: (value) {
          setState(() {
            _isPressed = value;
          });
        },
        child: Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: _isPressed ? Colors.orange.shade100 : Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Row(
            children: [
              widget.leading,
              const SizedBox(width: 12),
              Expanded(
                child: AppText(
                  text: widget.title,
                  fontSize: 16,
                  color: Colors.black87,
                ),
              ),
              const Icon(Icons.arrow_forward_ios, color: Colors.grey),
            ],
          ),
        ),
      ),
    );
  }
}
