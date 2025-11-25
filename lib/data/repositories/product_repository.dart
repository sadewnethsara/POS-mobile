import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:mobile_app/data/models/product.dart';

class ProductRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Future<Product?> getProductByBarcode(String barcode) async {
    try {
      final querySnapshot = await _firestore
          .collection('products')
          .where('barcode', isEqualTo: barcode)
          .limit(1)
          .get();

      if (querySnapshot.docs.isEmpty) return null;

      final doc = querySnapshot.docs.first;
      final data = doc.data();

      return Product()
        ..barcode = data['barcode'] ?? ''
        ..name = data['name'] ?? 'Unknown'
        ..price = (data['price'] as num).toDouble()
        ..stock = data['stock'] ?? 0
        ..imageUrl = data['imageUrl']
        ..syncStatus = 'synced'
        ..updatedAt = DateTime.now();
    } catch (e) {
      return null;
    }
  }
}
