import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:last_edit2/screens/profile/profile_card.dart';
import 'package:last_edit2/screens/profile/setting_section.dart';

import '../../Widgets/app_text.dart';
import '../../login/Login_screen.dart';
import 'cupertino_setting_tile.dart';
import 'cupertino_switch_tile.dart';

/* ---------------------- WIDGETS ---------------------- */
class ProfileScreen extends StatefulWidget {
  final String name;

  const ProfileScreen({super.key, required this.name});

  @override
  State<ProfileScreen> createState() => _ProfileScreen();
}

class _ProfileScreen extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: CupertinoPageScaffold(
        backgroundColor: Colors.grey[200],
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            SliverAppBar(
              automaticallyImplyLeading: false,
              backgroundColor: Colors.orange,
              expandedHeight: 100,
              flexibleSpace: FlexibleSpaceBar(
                background: Container(
                  //color: Colors.orangeAccent,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Colors.white, Colors.orange],
                      begin: AlignmentGeometry.topRight,
                      end: AlignmentGeometry.bottomLeft,
                    ),
                  ),
                  child: const Center(
                    child: AppText(
                      text: 'الملف الشخصي',
                      color: Colors.black87,
                      fontSize: 27.5,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
            ),
            SliverPadding(
              padding: const EdgeInsets.all(16),
              sliver: SliverList(
                delegate: SliverChildListDelegate([
                  ProfileCard(phoneNumber: widget.name),
                  const SizedBox(height: 20),

                  /// قسم الإعدادات العامة
                  SettingsSection(
                    children: [
                      CupertinoSettingTile(
                        icon: CupertinoIcons.paintbrush,
                        color: CupertinoColors.activeBlue,
                        title: 'المظهر',
                        subtitle: 'تخصيص التطبيق',
                      ),
                      CupertinoSettingTile(
                        icon: CupertinoIcons.lock,
                        color: CupertinoColors.systemRed,
                        title: 'الخصوصية',
                        subtitle: 'تحسين خصوصيتك',
                      ),
                      CupertinoSwitchTile(
                        icon: CupertinoIcons.moon,
                        color: CupertinoColors.systemOrange,
                        title: 'الوضع المظلم',
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  /// قسم حول التطبيق
                  SettingsSection(
                    children: [
                      CupertinoSettingTile(
                        icon: CupertinoIcons.square_arrow_right,
                        color: CupertinoColors.systemGrey,
                        title: 'تسجيل الخروج',
                        onTap:
                            _confirmSignOut, // ← هذا هو الجزء اللي ينفذ عملية تسجيل الخروج
                      ),
                      CupertinoSettingTile(
                        icon: CupertinoIcons.mail,
                        color: CupertinoColors.systemGrey,
                        title: 'تغيير البريد الإلكتروني',
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),

                  const Text(
                    'الحساب',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 10),

                  SettingsSection(
                    children: [
                      CupertinoSettingTile(
                        icon: CupertinoIcons.square_arrow_right,
                        color: CupertinoColors.systemGrey,
                        title: 'تسجيل الخروج',
                      ),
                      CupertinoSettingTile(
                        icon: CupertinoIcons.mail,
                        color: CupertinoColors.systemGrey,
                        title: 'تغيير البريد الإلكتروني',
                      ),
                    ],
                  ),

                  const SizedBox(height: 100), // مساحة تحت bottom navigation
                ]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _confirmSignOut() {
    showCupertinoDialog(
      context: context,
      builder: (_) => CupertinoAlertDialog(
        title: const Text('تأكيد تسجيل الخروج'),
        content: const Text('هل أنت متأكد من تسجيل الخروج؟'),
        actions: [
          CupertinoDialogAction(
            child: const Text('إلغاء'),
            onPressed: () => Navigator.pop(context),
          ),
          CupertinoDialogAction(
            child: const Text('تسجيل الخروج'),
            isDestructiveAction: true,
            onPressed: () async {
              await FirebaseAuth.instance.signOut();
              Navigator.of(context).pushAndRemoveUntil(
                CupertinoPageRoute(
                  builder: (_) => LoginPage(title: 'MallDash Delivery'),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
