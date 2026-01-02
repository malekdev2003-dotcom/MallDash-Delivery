import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../Widgets/delivery_cards.dart';
import '../../dialogs/create_shipment_dialog.dart';
import 'header_banner.dart';

import '../../Widgets/app_text.dart';

class HomeScreenContent extends StatelessWidget {
  final Map<String, dynamic>? userData;
  const HomeScreenContent({this.userData, super.key});

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: CupertinoPageScaffold(
        backgroundColor: const Color(0xffF2F2F7),
        child: Stack(
          children: [
            Positioned.fill(
              top: 300,
              child: SafeArea(
                top: false,
                child: ListView(
                  padding: const EdgeInsets.only(bottom: 180),
                  children: const [DeliveryCardList()],
                ),
              ),
            ),
            Positioned(top: 0, left: 0, right: 0, child: HomeHeaderBanner(userData: userData)),
            Positioned(
              bottom: 110,
              left: 16,
              child: SafeArea(
                child: CreateShipmentButton(userData: userData!),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CreateShipmentButton extends StatelessWidget {
  final Map<String, dynamic> userData;
  const CreateShipmentButton({required this.userData, super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        GestureDetector(
          onTap: () => showCreateShipmentDialog(context, userData),
          child: Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(colors: [Color(0xffFF9800), Color(0xffFF6F00)], begin: Alignment.topLeft, end: Alignment.bottomRight),
              boxShadow: [BoxShadow(color: Colors.orange.withOpacity(0.5), blurRadius: 16, offset: const Offset(0, 8))],
            ),
            child: const Icon(CupertinoIcons.cube_box, color: Colors.white, size: 30),
          ),
        ),
        const SizedBox(height: 6),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
          decoration: BoxDecoration(color: Colors.white.withOpacity(0.9), borderRadius: BorderRadius.circular(8)),
          child: const AppText(text: 'إنشاء شحنة', fontSize: 12, fontWeight: FontWeight.w600, color: Colors.black87),
        ),
      ],
    );
  }
}
