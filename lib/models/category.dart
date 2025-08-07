import 'package:cloud_firestore/cloud_firestore.dart';

class Category {
  final String id;
  final String name;
  final int pointsPerQuestion;
  final int timePerQuestion;

  Category({
    required this.id,
    required this.name,
    required this.pointsPerQuestion,
    required this.timePerQuestion,
  });

  factory Category.fromFirestore(Map<String, dynamic> data, String id) {
    return Category(
      id: id,
      name: data['name'] ?? '',
      pointsPerQuestion: data['pointsPerQuestion'] ?? 10,
      timePerQuestion: data['timePerQuestion'] ?? 10,
    );
  }
}
