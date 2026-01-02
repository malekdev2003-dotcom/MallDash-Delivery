import 'package:cloud_firestore/cloud_firestore.dart';

class ShipmentService {
  final _firestore = FirebaseFirestore.instance;

  // دالة لجلب عدد الشحنات
  Stream<int> getCount({required String userId, required String status}) {
    Query<Map<String, dynamic>> query = _firestore
        .collection('shipments')
        .where('userId', isEqualTo: userId);

    if (status.isNotEmpty) {
      query = query.where('status', isEqualTo: status);
    }

    return query.snapshots().map((snapshot) => snapshot.docs.length);
  }

  // دالة لجلب كل الشحنات (ممكن تستخدمها في ShipmentDetailScreen)
  Stream<QuerySnapshot<Map<String, dynamic>>> streamShipments({
    required String userId,
    required String status,
  }) {
    Query<Map<String, dynamic>> query = _firestore
        .collection('shipments')
        .where('userId', isEqualTo: userId);

    if (status.isNotEmpty) {
      query = query.where('status', isEqualTo: status);
    }

    return query.snapshots();
  }
}
