import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import '../profile/profile_screen.dart';
import '../track_order/track_order_screen.dart';
import 'home_screen_content.dart';

class HomePage extends StatefulWidget {
  const HomePage({required this.phoneNumber, super.key});
  final String phoneNumber;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  Map<String, dynamic>? userData;
  int currentIndex = 1;
  bool isLoading = true; // لإظهار الـ Loader أثناء جلب البيانات

  @override
  void initState() {
    super.initState();
    checkUserData();
  }

  Future<void> checkUserData() async {
    try {
      // جلب بيانات المستخدم من Firebase
      final doc = await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.phoneNumber)
          .get();

      if (doc.exists) {
        setState(() {
          userData = doc.data();
          isLoading = false;
        });
      } else {
        // إذا لم توجد بيانات، يمكن إعادة توجيه المستخدم لشاشة التسجيل
        setState(() => isLoading = false);
        // Navigator.pushReplacement(...) إذا أردت
      }
    } catch (e) {
      print('حدث خطأ أثناء جلب بيانات المستخدم: $e');
      setState(() => isLoading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    // شاشة انتظار أثناء التحميل
    if (isLoading) {
      return const Scaffold(body: Center(child: CupertinoActivityIndicator()));
    }

    // شاشة محتوى التطبيق بعد تحميل البيانات
    final List<Widget> screens = [
      TrackOrderScreen(userId: widget.phoneNumber),
      HomeScreenContent(userData: userData), // آمن الآن
      ProfileScreen(name: userData?['fullName']),
    ];

    return Scaffold(
      body: Stack(
        children: [
          screens[currentIndex],
          Positioned(
            left: 16,
            right: 16,
            bottom: 16,
            child: SafeArea(
              child: BottomNavBar(
                currentIndex: currentIndex,
                onTap: (index) => setState(() => currentIndex = index),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class BottomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;
  const BottomNavBar({
    required this.currentIndex,
    required this.onTap,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 70,
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.85),
        borderRadius: BorderRadius.circular(30),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          backgroundColor: Colors.transparent,
          elevation: 0,
          currentIndex: currentIndex,
          onTap: onTap,
          selectedItemColor: Colors.black,
          unselectedItemColor: Colors.grey[400],
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.local_shipping),
              label: "التتبع",
            ),
            BottomNavigationBarItem(icon: Icon(Icons.home), label: "الرئيسية"),
            BottomNavigationBarItem(
              icon: Icon(Icons.settings),
              label: "الإعدادات",
            ),
          ],
        ),
      ),
    );
  }
}
