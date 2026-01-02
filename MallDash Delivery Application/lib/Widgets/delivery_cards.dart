import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import '../../Widgets/app_text.dart';
import '../screens/pdf_viewer_screen.dart';
import '../utils/home_helpers.dart';

class DeliveryCardList extends StatelessWidget {
  const DeliveryCardList({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        children: [
          AppDeliveryCard(
            leading: const Icon(
              CupertinoIcons.cube_box,
              size: 32,
              color: Color(0xffFF6F00),
            ),
            title: 'MallDash\nعرض اسعار التوصيل داخل طرابلس',
            onTap: () {
              Navigator.of(context).push(
                CupertinoPageRoute(
                  builder: (_) => const PdfViewScreen(
                    assetPath: "assets/pdfs/MallDash.pdf",
                    title: 'التوصيل داخل طرابلس',
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 30),
          AppDeliveryCard(
            leading: const Icon(
              CupertinoIcons.cube_box,
              size: 32,
              color: Color(0xffFF6F00),
            ),
            title: 'MallDash\nعرض اسعار التوصيل خارج طرابلس',
            onTap: () {
              Navigator.of(context).push(
                CupertinoPageRoute(
                  builder: (_) => const PdfViewScreen(
                    assetPath: "assets/pdfs/MallDashOutSideMenu.pdf",
                    title: 'التوصيل خارج طرابلس',
                  ),
                ),
              );
            },
          ),
          const SizedBox(height: 30),
          AppDeliveryCard(
            leading: const Icon(
              FontAwesomeIcons.whatsapp,
              size: 32,
              color: Colors.green,
            ),
            title: 'الدعم الفني\nتواصل معنا عبر واتس اب',
            onTap: () => HomeHelpers.openWhatsApp(phoneNumber: '218927405836'),
          ),
          const SizedBox(height: 30),
          AppDeliveryCard(
            leading: SvgPicture.asset(
              'lib/icons/google_maps.svg',
              width: 28,
              height: 28,
            ),
            title: 'موقعنا \nاضغط للحصول على موقع الشركة',
            onTap: () => HomeHelpers.openCompanyLocation(),
          ),
        ],
      ),
    );
  }
}

class AppDeliveryCard extends StatefulWidget {
  final Widget leading;
  final String title;
  final VoidCallback onTap;

  const AppDeliveryCard({
    super.key,
    required this.leading,
    required this.title,
    required this.onTap,
  });

  @override
  State<AppDeliveryCard> createState() => _AppDeliveryCardState();
}

class _AppDeliveryCardState extends State<AppDeliveryCard> {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onTap();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: _isPressed
              ? Colors.orange.withOpacity(0.2)
              : CupertinoColors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Row(
          children: [
            widget.leading,
            const SizedBox(width: 12),
            Expanded(
              child: Text(widget.title, style: const TextStyle(fontSize: 16)),
            ),
            const Icon(
              CupertinoIcons.chevron_back,
              color: CupertinoColors.systemGrey,
            ),
          ],
        ),
      ),
    );
  }
}
