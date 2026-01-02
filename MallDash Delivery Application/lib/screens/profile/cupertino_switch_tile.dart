/* ---------------- SWITCH TILE ---------------- */

import 'package:flutter/cupertino.dart';

class CupertinoSwitchTile extends StatefulWidget {
  final IconData icon;
  final Color color;
  final String title;

  const CupertinoSwitchTile({
    super.key,
    required this.icon,
    required this.color,
    required this.title,
  });

  @override
  State<CupertinoSwitchTile> createState() => _CupertinoSwitchTileState();
}

class _CupertinoSwitchTileState extends State<CupertinoSwitchTile> {
  bool value = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              color: widget.color.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(widget.icon, color: widget.color),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(widget.title, style: const TextStyle(fontSize: 16)),
          ),
          CupertinoSwitch(
            value: value,
            onChanged: (v) {
              setState(() => value = v);
            },
          ),
        ],
      ),
    );
  }
}
