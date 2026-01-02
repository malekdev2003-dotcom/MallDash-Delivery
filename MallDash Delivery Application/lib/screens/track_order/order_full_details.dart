import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:last_edit2/Widgets/app_spacing.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../Widgets/app_text.dart';

class OrderFullDetailsScreen extends StatelessWidget {
  final Map<String, dynamic> order;

  const OrderFullDetailsScreen({super.key, required this.order});
  Color getStatusColor(String status) {
    switch (status) {
      case 'تم التوصيل':
        return Colors.green;
      case 'في الطريق':
        return Colors.orange;
      case 'راجعة':
        return Colors.red;
      case 'قيد المعالجة':
        return Colors.blue;
      case 'قيد الانتظار': // أضفناها هنا
        return Colors.grey.shade700;
      case 'ألغيت':
        return Colors.grey;
      default:
        return Colors.black;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: CupertinoPageScaffold(
        navigationBar: const CupertinoNavigationBar(
          middle: Text('تفاصيل الشحنة'),
          previousPageTitle: 'رجوع',
        ),
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: CupertinoColors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.15),
                    blurRadius: 10,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _infoRow(
                    icon: CupertinoIcons.number,
                    label: 'رقم الشحنة',
                    value: order['shipmentId'] ?? '',
                  ),
                  _divider(),

                  /// الحالة
                  Row(
                    children: [
                      const Icon(CupertinoIcons.info_circle),
                      const SizedBox(width: 8),
                      const AppText(
                        text: 'الحالة',
                        fontWeight: FontWeight.bold,
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: getStatusColor(
                            order['status'] ?? '',
                          ).withOpacity(0.15),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: AppText(
                          text: order['status'] ?? '',
                          color: getStatusColor(order['status'] ?? ''),
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  _divider(),

                  _infoRow(
                    icon: Icons.shop,
                    label: 'اسم المنتج / المحل',
                    value: order['productName'] ?? '',
                  ),
                  _divider(),

                  _infoRow(
                    icon: CupertinoIcons.location,
                    label: 'منطقة التوصيل',
                    value: order['area'] ?? '',
                  ),
                  _divider(),

                  _infoRow(
                    icon: CupertinoIcons.money_dollar,
                    label: 'قيمة الشحنة',
                    value: '${order['amount'] ?? 0} د.ل',
                  ),
                  _divider(),

                  _infoRow(
                    icon: CupertinoIcons.calendar,
                    label: 'تاريخ الإنشاء',
                    value: order['createdAt'] != null
                        ? (order['createdAt'] as Timestamp)
                              .toDate()
                              .toString()
                              .split(' ')[0]
                        : '',
                  ),
                  _divider(),

                  // رقم السائق مع أيقونة الاتصال
                  _infoRow(
                    icon: CupertinoIcons.phone,
                    label: 'رقم السائق',

                    value: order['driverPhoneNumber'].toString() ?? '',
                    isPhone: true,
                    context: context,
                  ),
                  // إضافة زر سحب الشحنة إذا كانت جاهزة للسحب
                  if (order['status'] == 'جاهزة للسحب') ...[
                    const SizedBox(height: 20),
                    GestureDetector(
                      onTap: () async {
                        final confirm = await showCupertinoDialog<bool>(
                          context: context,
                          builder: (_) => CupertinoAlertDialog(
                            title: const Text('تأكيد السحب'),
                            content: const Text(
                              'هل تريد سحب هذه الشحنة وإضافة قيمتها للمحفظة؟',
                            ),
                            actions: [
                              CupertinoDialogAction(
                                child: const Text('إلغاء'),
                                onPressed: () => Navigator.pop(context, false),
                              ),
                              CupertinoDialogAction(
                                child: const Text('تأكيد'),
                                onPressed: () => Navigator.pop(context, true),
                              ),
                            ],
                          ),
                        );

                        if (confirm != true) return;

                        final shipmentRef = FirebaseFirestore.instance
                            .collection('shipments')
                            .doc(order['shipmentId']);

                        final userRef = FirebaseFirestore.instance
                            .collection('users')
                            .doc(order['userPhone']);

                        try {
                          await FirebaseFirestore.instance.runTransaction((
                            tx,
                          ) async {
                            final shipmentSnap = await tx.get(shipmentRef);
                            final userSnap = await tx.get(userRef);

                            if (!shipmentSnap.exists) {
                              throw 'الشحنة غير موجودة';
                            }

                            if (!userSnap.exists) {
                              throw 'المستخدم غير موجود';
                            }

                            final currentStatus = shipmentSnap['status'];

                            /// ✅ أهم سطر: منع التكرار
                            if (currentStatus != 'جاهزة للسحب') {
                              throw 'تم سحب هذه الشحنة مسبقًا';
                            }

                            final amount = (shipmentSnap['amount'] ?? 0) as num;

                            /// تحديث الرصيد + تغيير الحالة معًا (عملية ذرية)
                            tx.update(userRef, {
                              'balance': FieldValue.increment(amount),
                            });

                            tx.update(shipmentRef, {
                              'status': 'مكتملة',
                              'withdrawnAt': FieldValue.serverTimestamp(),
                            });
                          });

                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text('تم سحب الشحنة بنجاح'),
                              ),
                            );
                            Navigator.pop(context);
                          }
                        } catch (e) {
                          if (context.mounted) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(content: Text(e.toString())),
                            );
                          }
                        }
                      },

                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        decoration: BoxDecoration(
                          color: Colors.green,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: const Center(
                          child: AppText(
                            text: 'سحب الشحنة',
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                            fontSize: 16,
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _infoRow({
    required IconData icon,
    required String label,
    required String value,
    bool isPhone = false,
    BuildContext? context,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, size: 22, color: Colors.orange),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(text: label, fontSize: 13, color: Colors.grey),
              const VSpace(4),
              Row(
                children: [
                  Expanded(
                    child: AppText(
                      text: value,
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (isPhone && context != null && value.isNotEmpty)
                    GestureDetector(
                      onTap: () async {
                        final tel = Uri.parse('tel:$value');
                        if (await canLaunchUrl(tel)) {
                          await launchUrl(tel);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('لا يمكن الاتصال الآن'),
                            ),
                          );
                        }
                      },
                      child: const Icon(
                        CupertinoIcons.phone_fill,
                        color: Colors.green,
                      ),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _divider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 14),
      child: Divider(color: Colors.grey.shade300),
    );
  }
}
