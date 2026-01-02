import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../Widgets/app_text.dart';

class WalletDialog extends StatelessWidget {
  final String phoneNumber;
  const WalletDialog({super.key, required this.phoneNumber});

  static void show(BuildContext context, String phoneNumber) {
    showCupertinoDialog(
      context: context,
      builder: (_) => WalletDialog(phoneNumber: phoneNumber),
    );
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<DocumentSnapshot>(
      stream: FirebaseFirestore.instance
          .collection('users')
          .doc(phoneNumber)
          .snapshots(),
      builder: (context, snapshot) {
        if (!snapshot.hasData)
          return const Center(child: CupertinoActivityIndicator());

        final data = snapshot.data!.data() as Map<String, dynamic>;
        final balance = (data['balance'] ?? 0).toDouble();
        final name = data['userName'] ?? '';
        final phone = data['phone'] ?? '';

        return Center(
          child: Container(
            width: 340,
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(28),
              gradient: LinearGradient(
                colors: [
                  Colors.orange.withOpacity(0.7),
                  Colors.deepOrange.withOpacity(0.8),
                ],
              ),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              textDirection: TextDirection.rtl,
              children: [
                const AppText(
                  text: 'محفظتي',
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 20),
                const AppText(text: 'الرصيد الحالي', color: Colors.white70),
                const SizedBox(height: 6),
                AppText(
                  text: '${balance.toStringAsFixed(2)} د.ل',
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                const SizedBox(height: 20),
                AppText(text: name, color: Colors.white, fontSize: 24),
                const SizedBox(height: 20),
                AppText(text: phone, color: Colors.white70, fontSize: 24),
              ],
            ),
          ),
        );
      },
    );
  }
}
