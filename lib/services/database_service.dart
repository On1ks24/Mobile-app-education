import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/category.dart';
import '../models/question.dart';

class DatabaseService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  Stream<List<Category>> getCategories() {
    return _firestore.collection('categories').snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Category.fromFirestore(doc.data(), doc.id)).toList();
    });
  }

  Stream<List<Question>> getQuestionsByCategory(String categoryId) {
    return _firestore.collection('questions').where('categoryId', isEqualTo: categoryId).snapshots().map((snapshot) {
      return snapshot.docs.map((doc) => Question.fromFirestore(doc.data(), doc.id)).toList();
    });
  }

  Future<void> updateUserData(String userId, Map<String, dynamic> data) async {
    await _firestore.collection('users').doc(userId).update(data);
  }
}
