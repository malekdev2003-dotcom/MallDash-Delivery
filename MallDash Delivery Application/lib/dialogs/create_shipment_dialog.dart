import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class CreateShipmentDialog extends StatefulWidget {
  final Map<String, dynamic> userData; // بيانات الزبون

  const CreateShipmentDialog({super.key, required this.userData});

  @override
  State<CreateShipmentDialog> createState() => _CreateShipmentDialogState();
}

class _CreateShipmentDialogState extends State<CreateShipmentDialog> {
  final TextEditingController recipientNameController = TextEditingController();
  final TextEditingController recipientPhoneController =
      TextEditingController();
  final TextEditingController productNameController = TextEditingController();
  final TextEditingController amountController = TextEditingController();
  final TextEditingController notesController = TextEditingController();

  String? deliveryType; // ملابس، طعام، إلخ
  String? deliveryGender; // رجالي / نسائي
  String? area; // المنطقة
  String? shipmentOption = "جمع الطلبية"; // radio default

  @override
  void dispose() {
    recipientNameController.dispose();
    recipientPhoneController.dispose();
    productNameController.dispose();
    amountController.dispose();
    notesController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Container(
        padding: const EdgeInsets.all(16),
        constraints: BoxConstraints(
          maxHeight: MediaQuery.of(context).size.height * 0.85,
        ),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            colors: [Colors.deepOrangeAccent, Colors.orangeAccent],
            begin: Alignment.bottomRight,
            end: Alignment.topLeft,
          ),
          borderRadius: BorderRadius.circular(24),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.25),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'إنشاء شحنة',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),

              // نوع التوصيل
              _buildDropdown(
                label: 'نوع التوصيل',
                value: deliveryType,
                items: const ['ملابس', 'طعام', 'أجهزة', 'أخرى'],
                onChanged: (v) => setState(() => deliveryType = v),
              ),
              const SizedBox(height: 12),

              // جنس المستلم
              _buildDropdown(
                label: 'جنس المستلم',
                value: deliveryGender,
                items: const ['رجالي', 'نسائي'],
                onChanged: (v) => setState(() => deliveryGender = v),
              ),
              const SizedBox(height: 12),

              // اسم المستلم
              _buildTextField(recipientNameController, 'اسم المستلم'),
              const SizedBox(height: 12),

              // رقم الهاتف
              _buildTextField(
                recipientPhoneController,
                'رقم هاتف المستلم',
                keyboard: TextInputType.phone,
              ),
              const SizedBox(height: 12),

              // المنطقة
              _buildDropdown(
                label: 'المنطقة',
                value: area,
                items: const ['طرابلس', 'بنغازي', 'مصراتة', 'الزاوية', 'سبها'],
                onChanged: (v) => setState(() => area = v),
              ),
              const SizedBox(height: 12),

              // اسم المنتج
              _buildTextField(productNameController, 'اسم المنتج'),
              const SizedBox(height: 12),

              // المبلغ
              _buildTextField(
                amountController,
                'المبلغ',
                keyboard: TextInputType.number,
              ),
              const SizedBox(height: 12),

              // طريقة التسليم
              const Text(
                'طريقة التسليم',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              RadioListTile<String>(
                value: "جمع الطلبية",
                groupValue: shipmentOption,
                title: const Text(
                  'جمع الطلبية',
                  style: TextStyle(color: Colors.white),
                ),
                activeColor: Colors.white,
                onChanged: (v) => setState(() => shipmentOption = v),
              ),
              RadioListTile<String>(
                value: "الحضور للمقر",
                groupValue: shipmentOption,
                title: const Text(
                  'الحضور للمقر',
                  style: TextStyle(color: Colors.white),
                ),
                activeColor: Colors.white,
                onChanged: (v) => setState(() => shipmentOption = v),
              ),

              // الملاحظات
              _buildTextField(notesController, 'الملاحظات', maxLines: 3),
              const SizedBox(height: 16),

              // الأزرار
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () async {
                      bool? confirm = await showDialog(
                        context: context,
                        barrierDismissible: false,
                        builder: (_) => AlertDialog(
                          title: const Text('تأكيد الإلغاء'),
                          content: const Text(
                            'هل تريد فعلاً إلغاء إنشاء الشحنة؟',
                          ),
                          actions: [
                            TextButton(
                              onPressed: () => Navigator.pop(context, false),
                              child: const Text('لا'),
                            ),
                            TextButton(
                              onPressed: () => Navigator.pop(context, true),
                              child: const Text('نعم'),
                            ),
                          ],
                        ),
                      );
                      if (confirm ?? false) Navigator.pop(context);
                    },
                    child: const Text('إلغاء'),
                  ),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: Colors.orange,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: _createShipment,
                    child: const Text('تأكيد'),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _createShipment() async {
    if (recipientNameController.text.isEmpty ||
        recipientPhoneController.text.isEmpty ||
        productNameController.text.isEmpty ||
        amountController.text.isEmpty ||
        deliveryType == null ||
        deliveryGender == null ||
        area == null ||
        shipmentOption == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('يرجى ملء جميع الحقول الأساسية!')),
      );
      return;
    }

    try {
      final user = FirebaseAuth.instance.currentUser;
      if (user == null) throw 'لم يتم تسجيل الدخول!';
      final shipmentId = generateShipmentId();
      try {
        await FirebaseFirestore.instance
            .collection('shipments')
            .doc(shipmentId) // 👈 هذا هو الـ Document ID
            .set({
              'shipmentId': shipmentId, // (اختياري لكن مفيد)
              'userId': widget.userData['phone'], // ← استخدم رقم الهاتف بدل UID
              'userName': widget.userData['fullName'] ?? '',
              'userPhone': widget.userData['phone'] ?? user.phoneNumber ?? '',
              'recipientName': recipientNameController.text.trim(),
              'recipientPhone': recipientPhoneController.text.trim(),
              'productName': productNameController.text.trim(),
              'amount': double.tryParse(amountController.text.trim()) ?? 0,
              'deliveryType': deliveryType,
              'deliveryGender': deliveryGender,
              'area': area,
              'shipmentOption': shipmentOption,
              'notes': notesController.text.trim(),
              'status': 'قيد الانتظار',
              'driverPhoneNumber': '',
              'financialStatus': false,
              'deliveryFee': 20,
              'createdAt': FieldValue.serverTimestamp(),
            });
      } catch (e) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('حدث خطأ أثناء إنشاء الشحنة: $e')),
        );
      }
      Navigator.pop(context);

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('تم إنشاء الشحنة بنجاح!')));
    } catch (e) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('حدث خطأ أثناء إنشاء الشحنة: $e')));
    }
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label, {
    TextInputType keyboard = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboard,
      maxLines: maxLines,
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        labelText: label,
        labelStyle: const TextStyle(color: Colors.white70),
        filled: true,
        fillColor: Colors.white.withOpacity(0.2),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }

  Widget _buildDropdown({
    required String label,
    String? value,
    required List<String> items,
    required void Function(String?) onChanged,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.2),
        borderRadius: BorderRadius.circular(12),
      ),
      child: DropdownButton<String>(
        value: value,
        hint: Text(label, style: const TextStyle(color: Colors.white70)),
        isExpanded: true,
        underline: const SizedBox(),
        dropdownColor: Colors.orange.shade400,
        items: items
            .map(
              (e) => DropdownMenuItem(
                value: e,
                child: Text(e, style: const TextStyle(color: Colors.white)),
              ),
            )
            .toList(),
        onChanged: onChanged,
      ),
    );
  }
}

/// طريقة الاستدعاء مع تمرير بيانات الزبون
void showCreateShipmentDialog(
  BuildContext context,
  Map<String, dynamic> userData,
) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (_) => CreateShipmentDialog(userData: userData),
  );
}

String generateShipmentId() {
  final random = DateTime.now().millisecondsSinceEpoch % 1000000;
  return random.toString().padLeft(6, '0');
}
