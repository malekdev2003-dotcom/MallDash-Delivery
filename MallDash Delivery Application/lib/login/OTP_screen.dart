import 'dart:async';
import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import '../Widgets/app_button.dart';
import '../Widgets/app_otp_field.dart';
import '../Widgets/app_spacing.dart';
import '../Widgets/app_text.dart';
import '../screens/home_page/home_page.dart';
import 'information_screen.dart';

class Otp extends StatefulWidget {
  final String number;
  final String verificationId;

  const Otp({super.key, required this.number, required this.verificationId});

  @override
  State<Otp> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<Otp> {
  int counter = 60;
  bool resendEnabled = false;
  Timer? timer;
  final List<FocusNode> otpFocusNodes = List.generate(6, (_) => FocusNode());
  final List<TextEditingController> otpControllers = List.generate(
    6,
    (_) => TextEditingController(),
  );
  bool _isVerifying = false;

  @override
  void initState() {
    super.initState();
    startCountDown();
  }

  void startCountDown() {
    timer?.cancel();
    counter = 60;
    resendEnabled = false;

    timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (counter > 0) {
        setState(() => counter--);
      } else {
        t.cancel();
        setState(() => resendEnabled = true);
      }
    });
  }

  Future<void> verifyOTP() async {
    String smsCode = otpControllers.map((c) => c.text).join();
    setState(() => _isVerifying = true);

    try {
      final credential = PhoneAuthProvider.credential(
        verificationId: widget.verificationId,
        smsCode: smsCode,
      );

      // تسجيل الدخول
      UserCredential userCredential = await FirebaseAuth.instance
          .signInWithCredential(credential);

      final phoneNumber = widget.number;

      // تحقق من وجود المستخدم في Firestore
      DocumentSnapshot userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(phoneNumber)
          .get();

      if (userDoc.exists) {
        // موجود بالفعل -> انتقل للصفحة الرئيسية
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => HomePage(phoneNumber: widget.number),
          ),
        );
      } else {
        // غير موجود -> انتقل لإكمال البيانات
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => InformationScreen(phoneNumber)),
        );
      }
    } on FirebaseAuthException catch (e) {
      setState(() => _isVerifying = false);
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('خطأ: ${e.message}')));
    }
  }

  @override
  void dispose() {
    timer?.cancel();
    for (var c in otpControllers) c.dispose();
    for (var f in otpFocusNodes) f.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('رجوع')),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const VSpace(60),
                const AppText(
                  text: 'ادخل الرمز المكون من 6 أرقام الذي تم إرساله إلى جهازك',
                  fontSize: 24,
                ),
                const VSpace(40),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(6, (index) {
                    return AppOtpField(
                      controller: otpControllers[index],
                      focusNode: otpFocusNodes[index],
                      nextFocus: index < 5 ? otpFocusNodes[index + 1] : null,
                    );
                  }),
                ),
                const VSpace(50),
                AppButton(
                  title: _isVerifying ? 'جارٍ التحقق...' : 'التحقق',
                  onPressed: _isVerifying ? null : verifyOTP,
                ),
                const VSpace(40),
                Row(
                  textDirection: TextDirection.rtl,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    AppButton(
                      title: 'إعادة إرسال الرمز',
                      width: 220,
                      enabled: resendEnabled,
                      onPressed: resendEnabled ? startCountDown : null,
                    ),
                    const SizedBox(width: 16),
                    AppText(text: '$counter s', fontSize: 18),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
