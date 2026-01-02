import 'package:flutter/cupertino.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import '../../Widgets/app_text.dart';
import '../../Widgets/shipment_order_card.dart';
import 'order_full_details.dart';

class ShipmentDetailScreen extends StatefulWidget {
  final String userId;
  final String title;
  final String status;

  const ShipmentDetailScreen({
    super.key,
    required this.userId,
    required this.title,
    required this.status,
  });

  @override
  State<ShipmentDetailScreen> createState() => _ShipmentDetailScreenState();
}

class _ShipmentDetailScreenState extends State<ShipmentDetailScreen> {
  String searchText = '';

  Query<Map<String, dynamic>> _getQuery() {
    Query<Map<String, dynamic>> query = FirebaseFirestore.instance
        .collection('shipments')
        .where('userId', isEqualTo: widget.userId);

    // إذا كان status مش فاضي → فلترة حسب الحالة
    if (widget.status.isNotEmpty) {
      query = query.where('status', isEqualTo: widget.status);
    }

    return query;
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: CupertinoPageScaffold(
        navigationBar: CupertinoNavigationBar(middle: Text(widget.title)),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                CupertinoSearchTextField(
                  backgroundColor: Colors.grey[200],
                  placeholder: 'بحث عن شحنة...',
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                    stream: _getQuery().snapshots(),
                    builder: (context, snapshot) {
                      if (snapshot.connectionState == ConnectionState.waiting) {
                        return const Center(
                          child: CupertinoActivityIndicator(),
                        );
                      }

                      final orders =
                          snapshot.data?.docs
                              .map((doc) => {...doc.data(), 'id': doc.id})
                              .toList() ??
                          [];

                      final filteredOrders = orders.where((order) {
                        final text = searchText.toLowerCase();
                        return order.values.any(
                          (value) =>
                              value.toString().toLowerCase().contains(text),
                        );
                      }).toList();

                      if (filteredOrders.isEmpty) {
                        return Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                CupertinoIcons.cube_box,
                                size: 80,
                                color: Colors.grey[400],
                              ),
                              const SizedBox(height: 16),
                              const AppText(
                                text: 'لا توجد شحنات حالياً',
                                fontSize: 24,
                                fontWeight: FontWeight.bold,
                                color: Colors.grey,
                              ),
                              const SizedBox(height: 8),
                              const AppText(
                                text: 'عندما يتم إضافة شحنات جديدة ستظهر هنا',
                                fontSize: 16,
                                color: Colors.grey,
                              ),
                            ],
                          ),
                        );
                      }

                      return ListView.builder(
                        physics: const BouncingScrollPhysics(),
                        itemCount: filteredOrders.length,
                        itemBuilder: (context, index) {
                          final order = filteredOrders[index];
                          return ShipmentOrderCard(
                            order: order,
                            onTap: () {
                              Navigator.push(
                                context,
                                CupertinoPageRoute(
                                  builder: (_) =>
                                      OrderFullDetailsScreen(order: order),
                                ),
                              );
                            },
                          );
                        },
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
