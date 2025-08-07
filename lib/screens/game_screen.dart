import 'package:flutter/material.dart';
import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import '../services/database_service.dart';
import '../models/category.dart';
import '../models/question.dart';

class GameScreen extends StatefulWidget {
  final Category category;

  const GameScreen({super.key, required this.category});

  @override
  _GameScreenState createState() => _GameScreenState();
}

class _GameScreenState extends State<GameScreen> with TickerProviderStateMixin {
  int _score = 0;
  int _currentQuestionIndex = 0;
  List<Question> _questions = [];
  bool _isLoading = true;
  int _timeLeft = 0;
  Timer? _timer;
  final User? user = FirebaseAuth.instance.currentUser;
  late AnimationController _timerController;

  @override
  void initState() {
    super.initState();
    _timeLeft = widget.category.timePerQuestion;
    _timerController = AnimationController(
      vsync: this,
      duration: Duration(seconds: widget.category.timePerQuestion),
    )..forward();

    DatabaseService().getQuestionsByCategory(widget.category.id).listen((questions) {
      setState(() {
        _questions = questions;
        _isLoading = false;
      });
      _startTimer();
    });
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (_timeLeft > 0) {
          _timeLeft--;
          _timerController.value = _timeLeft / widget.category.timePerQuestion;
        } else {
          _endGame();
        }
      });
    });
  }

  void _endGame() {
    _timer?.cancel();
    if (user != null && _score > 0) {
      FirebaseFirestore.instance.collection('users').doc(user!.uid).update({
        'score': FieldValue.increment(_score),
      });
    }
    Navigator.pop(context);
  }

  void _checkAnswer(String selectedAnswer) {
    final currentQuestion = _questions[_currentQuestionIndex];

    if (selectedAnswer == currentQuestion.correctAnswer) {
      setState(() {
        _score += widget.category.pointsPerQuestion;
        _currentQuestionIndex++;
        _timeLeft = widget.category.timePerQuestion;
        _timerController.reset();
        _timerController.forward();
      });
    } else {
      _endGame();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _timerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return Scaffold(
        backgroundColor: const Color(0xFF121212),
        body: const Center(
          child: CircularProgressIndicator(
            color: Color(0xFF6200EE),
          ),
        ),
      );
    }

    if (_currentQuestionIndex >= _questions.length) {
      return Scaffold(
        backgroundColor: const Color(0xFF121212),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.celebration, size: 80, color: Color(0xFF03DAC6)),
              const SizedBox(height: 24),
              Text(
                'Поздравляем!',
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 16),
              Text(
                'Вы набрали $_score очков',
                style: const TextStyle(fontSize: 20),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF6200EE),
                  padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
                ),
                onPressed: () => Navigator.pop(context),
                child: const Text('Вернуться'),
              ),
            ],
          ),
        ),
      );
    }

    final question = _questions[_currentQuestionIndex];
    final progress = (_currentQuestionIndex + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: Text(
          widget.category.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF1F1F1F),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Прогресс-бар и счет
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Вопрос ${_currentQuestionIndex + 1}/${_questions.length}',
                  style: const TextStyle(fontSize: 16, color: Colors.grey),
                ),
                Text(
                  'Очки: $_score',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF03DAC6),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            LinearProgressIndicator(
              value: progress,
              backgroundColor: Colors.grey[800],
              color: const Color(0xFF6200EE),
              minHeight: 6,
              borderRadius: BorderRadius.circular(3),
            ),
            const SizedBox(height: 30),

            // Таймер
            Center(
              child: SizedBox(
                width: 80,
                height: 80,
                child: Stack(
                  children: [
                    AnimatedBuilder(
                      animation: _timerController,
                      builder: (context, child) {
                        return CircularProgressIndicator(
                          value: _timerController.value,
                          strokeWidth: 6,
                          backgroundColor: Colors.grey[800],
                          color: _timeLeft > 5
                              ? const Color(0xFF03DAC6)
                              : Colors.red,
                        );
                      },
                    ),
                    Center(
                      child: Text(
                        '$_timeLeft',
                        style: const TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 30),

            // Вопрос
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF1E1E1E),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                question.questionText,
                style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w500),
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 30),

            // Варианты ответов
            Expanded(
              child: ListView.separated(
                physics: const BouncingScrollPhysics(),
                separatorBuilder: (context, index) => const SizedBox(height: 16),
                itemCount: question.options.length,
                itemBuilder: (context, index) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF1E1E1E),
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                    onPressed: () => _checkAnswer(question.options[index]),
                    child: Text(
                      question.options[index],
                      style: const TextStyle(fontSize: 18),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}