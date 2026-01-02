import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../Widgets/app_button.dart';
import '../Widgets/app_spacing.dart';
import '../Widgets/app_text.dart';
import '../Widgets/app_text_field.dart';
import '../screens/home_page/home_page.dart';

class InformationScreen extends StatefulWidget {
  final String phoneNumber;

  const InformationScreen(this.phoneNumber, {super.key});

  @override
  State<InformationScreen> createState() => _InformationScreenState();
}

class _InformationScreenState extends State<InformationScreen> {
  final TextEditingController fullNameController = TextEditingController();
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  String? selectedAddress;

  @override
  void dispose() {
    fullNameController.dispose();
    userNameController.dispose();
    emailController.dispose();
    super.dispose();
  }

  Future<void> saveUserData() async {
    if (fullNameController.text.isEmpty ||
        userNameController.text.isEmpty ||
        emailController.text.isEmpty ||
        selectedAddress == null) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('الرجاء ملء جميع الحقول')));
      return;
    }

    try {
      await FirebaseFirestore.instance
          .collection('users')
          .doc(widget.phoneNumber) // رقم الهاتف كـ doc ID
          .set({
            'fullName': fullNameController.text.trim(),
            'userName': userNameController.text.trim(),
            'email': emailController.text.trim(),
            'address': selectedAddress,
            'phone': widget.phoneNumber,
            'balance': 0,
            'createdAt': FieldValue.serverTimestamp(),
          });

      // الانتقال إلى الصفحة الرئيسية بعد الحفظ
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomePage(phoneNumber: widget.phoneNumber),
        ),
      );
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('حدث خطأ: $e')));
    }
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
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const VSpace(40),
                const AppText(
                  text: 'معلومات الملف الشخصي',
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  textAlign: TextAlign.center,
                ),
                const VSpace(60),

                /// الاسم الكامل
                AppTextField(
                  keyboardType: TextInputType.text,
                  controller: fullNameController,
                  hint: 'الاسم الكامل',
                  hintirectrion: TextDirection.rtl,
                  textDirection: TextDirection.rtl,
                ),
                const VSpace(24),

                /// اسم المستخدم
                AppTextField(
                  keyboardType: TextInputType.text,
                  controller: userNameController,
                  hint: 'اسم المستخدم',
                  hintirectrion: TextDirection.rtl,

                  textDirection: TextDirection.rtl,
                ),
                const VSpace(24),

                /// البريد الإلكتروني
                AppTextField(
                  controller: emailController,
                  hint: 'البريد الإلكتروني',
                  hintirectrion: TextDirection.rtl,

                  keyboardType: TextInputType.emailAddress,
                ),
                const VSpace(32),

                /// عنوان السكن
                DropdownButtonFormField<String>(
                  value: selectedAddress,
                  hint: const AppText(text: 'عنوان السكن'),

                  items: const ['طرابلس', 'بنغازي', 'مصراتة', 'الزاوية', 'سبها']
                      .map(
                        (value) => DropdownMenuItem(
                          value: value,
                          child: AppText(text: value),
                        ),
                      )
                      .toList(),
                  onChanged: (value) {
                    setState(() => selectedAddress = value);
                  },
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 18,
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.orange,
                        width: 2,
                      ),
                    ),
                    errorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide(color: Colors.grey.shade300),
                    ),
                    focusedErrorBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(
                        color: Colors.orange,
                        width: 2,
                      ),
                    ),
                  ),
                ),
                const VSpace(50),

                /// زر التأكيد
                AppButton(title: 'تأكيد', onPressed: saveUserData),

                const VSpace(30),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
