import 'package:flutter/material.dart';
import 'package:last_edit2/Widgets/app_container.dart';
import '../Widgets/app_button.dart';
import '../Widgets/app_colors.dart';
import '../Widgets/app_spacing.dart';
import '../Widgets/app_text.dart';
import '../Widgets/app_text_field.dart';

import 'package:firebase_auth/firebase_auth.dart';

import 'OTP_screen.dart';

class LoginPage extends StatefulWidget {
  final String title;
  const LoginPage({super.key, required this.title});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _phoneController = TextEditingController();
  final FirebaseAuth _auth = FirebaseAuth.instance;
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  void sendOTP() async {
    String phone = '+218${_phoneController.text.trim()}';
    setState(() => _isLoading = true);

    await _auth.verifyPhoneNumber(
      phoneNumber: phone,
      timeout: const Duration(seconds: 60),
      verificationCompleted: (PhoneAuthCredential credential) async {
        await _auth.signInWithCredential(credential);
      },
      verificationFailed: (FirebaseAuthException e) {
        setState(() => _isLoading = false);
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('خطأ: ${e.message}')));
      },
      codeSent: (String verificationId, int? resendToken) {
        setState(() => _isLoading = false);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => Otp(number: phone, verificationId: verificationId),
          ),
        );
      },
      codeAutoRetrievalTimeout: (String verificationId) {},
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            children: [
              const VSpace(80),
              const Icon(
                Icons.location_on_outlined,
                size: 120,
                color: AppColors.primary,
              ),
              const VSpace(40),
              AppText(
                text: widget.title,
                fontSize: 32,
                fontWeight: FontWeight.bold,
              ),
              const VSpace(16),
              const AppText(
                text: 'تسجيل الدخول',
                fontSize: 28,
                fontWeight: FontWeight.bold,
              ),
              const VSpace(12),
              const AppText(
                text: 'ادخل رقم الهاتف لإرسال رمز التحقق',
                fontSize: 16,
                color: AppColors.textGrey,
              ),
              const VSpace(24),
              AppTextField(
                controller: _phoneController,
                hint: 'رقم الهاتف',
                prefix: Row(
                  mainAxisSize: MainAxisSize.min, // مهم جداً
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(left: 8.0, right: 4),
                      child: Image.asset(
                        "lib/images/img.png",
                        height: 22,
                        width: 22,
                      ),
                    ),
                    const Text(' +218 '),
                    Container(
                      height: 24,
                      width: 1,
                      color: Colors.black,
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                    ),
                  ],
                ),
              ),

              const VSpace(32),
              AppButton(
                title: _isLoading ? 'جارٍ الإرسال...' : 'إرسال رمز التحقق',
                enabled: !_isLoading,
                onPressed: sendOTP,
              ),
              const VSpace(32),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                textDirection: TextDirection.rtl,
                children: [
                  const AppText(
                    text: 'ليس لديك حساب؟ ',
                    fontSize: 16,
                    color: AppColors.textGrey,
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: const AppText(
                      text: 'سجل',
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
