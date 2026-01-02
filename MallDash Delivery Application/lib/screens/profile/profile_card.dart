import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:last_edit2/Widgets/app_button.dart';

import '../../Widgets/app_text.dart';

class ProfileCard extends StatelessWidget {
  final String phoneNumber;

  const ProfileCard({super.key, required this.phoneNumber});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: CupertinoColors.activeOrange,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          const CircleAvatar(
            radius: 30,
            backgroundImage: AssetImage('lib/images/img_1.png'),
          ),
          const SizedBox(width: 16),
          AppText(
            text: '$phoneNumber',

            color: CupertinoColors.white,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ],
      ),
    );
  }
}
