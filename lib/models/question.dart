import 'package:cloud_firestore/cloud_firestore.dart';

class Question {
  final String id;
  final String categoryId;
  final String questionText;
  final String correctAnswer;
  final List<String> options;

  Question({
    required this.id,
    required this.categoryId,
    required this.questionText,
    required this.correctAnswer,
    required this.options,
  });

  factory Question.fromFirestore(Map<String, dynamic> data, String id) {
    return Question(
      id: id,
      categoryId: data['categoryId'],
      questionText: data['questionText'],
      correctAnswer: data['correctAnswer'],
      options: List<String>.from(data['options']),
    );
  }
}

