
import 'package:cloud_firestore/cloud_firestore.dart';

class FirestoreTest {
  static Future<void> saveTestData() async {
    try {
      await FirebaseFirestore.instance
          .collection('test')
          .doc('first_document')
          .set({
        'name': 'Gopi',
        'project': 'Smart Fitness',
        'status': 'Connected',
        'createdAt': FieldValue.serverTimestamp(),
      });

      print('Firestore data saved successfully!');
    } catch (e) {
      print('Firestore Error: $e');
    }
  }
}
