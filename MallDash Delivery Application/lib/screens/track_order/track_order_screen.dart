import 'package:flutter/cupertino.dart';
import '../../Widgets/shipment_card.dart';
import '../../utils/shipment_helpers.dart';
import '../../models/shipment_status.dart';
import 'shipment_detail_screen.dart';
import '../../services/shipment_service.dart';

class TrackOrderScreen extends StatelessWidget {
  final String userId;
  TrackOrderScreen({super.key, required this.userId});

  final _service = ShipmentService();

  @override
  Widget build(BuildContext context) {
    return CupertinoPageScaffold(
      navigationBar: const CupertinoNavigationBar(
        middle: Text('التتبع', style: TextStyle(fontSize: 25)),
        automaticallyImplyLeading: false,
      ),
      child: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),

          itemCount: shipmentStatuses.length,
          itemBuilder: (_, i) {
            final item = shipmentStatuses[i];

            return Padding(
              padding: const EdgeInsets.only(bottom: 16),
              child: StreamBuilder<int>(
                stream: _service.getCount(
                  userId: userId,
                  status: item.title == 'الشحنات الكلية'
                      ? '' // لا فلترة → كل الشحنات
                      : ShipmentHelpers.statusMap[item.title]!,
                ),
                builder: (_, snap) {
                  return ShipmentCard(
                    title: item.title,
                    icon: item.icon,
                    color: item.color,
                    count: snap.data ?? 0,
                    onTap: () {
                      Navigator.push(
                        context,
                        CupertinoPageRoute(
                          builder: (_) => ShipmentDetailScreen(
                            userId: userId,
                            title: item.title,
                            status: item.title == 'الشحنات الكلية'
                                ? '' // جلب كل الشحنات
                                : ShipmentHelpers.statusMap[item.title]!,
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
