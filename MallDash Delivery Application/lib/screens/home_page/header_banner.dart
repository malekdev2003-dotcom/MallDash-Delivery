import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../../Widgets/app_text.dart';
import '../../Widgets/wallet_card.dart';

class HomeHeaderBanner extends StatelessWidget {
  final Map<String, dynamic>? userData;
  const HomeHeaderBanner({this.userData, super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Container(
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.white, Colors.orange],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
          borderRadius: const BorderRadius.all(Radius.circular(20)),
        ),
        child: Column(
          children: [
            _HomeHeader(userData: userData),
            const _HomeBanner(),
          ],
        ),
      ),
    );
  }
}

class _HomeHeader extends StatelessWidget {
  final Map<String, dynamic>? userData;
  const _HomeHeader({this.userData, super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 18),
      child: Row(
        children: [
          Expanded(
            child: AppText(
              text: userData != null
                  ? 'مرحبا ${userData!['fullName']}'
                  : 'المستخدم',
              color: CupertinoColors.systemBrown,
              fontSize: 22,
              fontWeight: FontWeight.bold,
            ),
          ),
          GestureDetector(child: _HeaderIcon(icon: CupertinoIcons.bell)),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () {
              if (userData != null) {
                showCupertinoDialog(
                  context: context,
                  builder: (context) =>
                      WalletDialog(phoneNumber: userData!['phone']),
                );
              }
            },
            child: _HeaderIcon(icon: CupertinoIcons.creditcard),
          ),
        ],
      ),
    );
  }
}

class _HeaderIcon extends StatelessWidget {
  final IconData icon;
  const _HeaderIcon({required this.icon, super.key});
  @override
  Widget build(BuildContext context) {
    return Container(
      width: 36,
      height: 36,
      decoration: BoxDecoration(
        color: CupertinoColors.activeOrange.withOpacity(0.88),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Icon(icon, color: CupertinoColors.white),
    );
  }
}

class _HomeBanner extends StatelessWidget {
  const _HomeBanner({super.key});
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 0),
      child: SizedBox(
        height: 170,
        child: Row(
          children: [
            const SizedBox(width: 16),
            const Expanded(
              child: Text(
                'خدمات توصيل سريعة وآمنة\nابدأ شحنتك الآن',
                style: TextStyle(
                  color: CupertinoColors.systemBrown,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            Image.asset(
              'lib/images/mallDash-removebg.png',
              height: 140,
              fit: BoxFit.contain,
            ),
            const SizedBox(width: 12),
          ],
        ),
      ),
    );
  }
}
