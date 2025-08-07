import 'package:cloud_firestore/cloud_firestore.dart';

void main() async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;

  // Добавление категорий
  List<Map<String, dynamic>> categories = [
    {'name': 'Арифметика', 'pointsPerQuestion': 10, 'timePerQuestion': 15},
    {'name': 'Производные', 'pointsPerQuestion': 20, 'timePerQuestion': 20},
    {'name': 'Геометрия', 'pointsPerQuestion': 15, 'timePerQuestion': 18},
    {'name': 'Дошкольники', 'pointsPerQuestion': 5, 'timePerQuestion': 10},
    {'name': 'Начальная школа', 'pointsPerQuestion': 8, 'timePerQuestion': 12},
  ];

  List<String> categoryIds = [];

  for (var category in categories) {
    DocumentReference docRef = await firestore.collection('categories').add(category);
    categoryIds.add(docRef.id);
  }

  // Добавление вопросов
  List<Map<String, dynamic>> questions = [
    // Вопросы для категории Арифметика
    {'categoryId': categoryIds[0], 'questionText': 'Сколько будет 2+2?', 'correctAnswer': '4', 'options': ['3', '4', '5']},
    {'categoryId': categoryIds[0], 'questionText': 'Сколько будет 3*3?', 'correctAnswer': '9', 'options': ['6', '9', '12']},
    {'categoryId': categoryIds[0], 'questionText': 'Сколько будет 5-2?', 'correctAnswer': '3', 'options': ['1', '3', '4']},
    {'categoryId': categoryIds[0], 'questionText': 'Сколько будет 10/2?', 'correctAnswer': '5', 'options': ['4', '5', '6']},
    {'categoryId': categoryIds[0], 'questionText': 'Сколько будет 7+3?', 'correctAnswer': '10', 'options': ['9', '10', '11']},
    {'categoryId': categoryIds[0], 'questionText': 'Сколько будет 4*5?', 'correctAnswer': '20', 'options': ['15', '20', '25']},
    {'categoryId': categoryIds[0], 'questionText': 'Сколько будет 6-3?', 'correctAnswer': '3', 'options': ['2', '3', '4']},
    {'categoryId': categoryIds[0], 'questionText': 'Сколько будет 8/2?', 'correctAnswer': '4', 'options': ['3', '4', '5']},
    {'categoryId': categoryIds[0], 'questionText': 'Сколько будет 9+1?', 'correctAnswer': '10', 'options': ['9', '10', '11']},
    {'categoryId': categoryIds[0], 'questionText': 'Сколько будет 2*6?', 'correctAnswer': '12', 'options': ['10', '12', '14']},

    // Вопросы для категории Производные
    {'categoryId': categoryIds[1], 'questionText': 'Что такое производная?', 'correctAnswer': 'Скорость изменения функции', 'options': ['Значение функции', 'Скорость изменения функции', 'Интеграл функции']},
    {'categoryId': categoryIds[1], 'questionText': 'Производная от константы?', 'correctAnswer': '0', 'options': ['1', '0', '-1']},
    {'categoryId': categoryIds[1], 'questionText': 'Производная от x?', 'correctAnswer': '1', 'options': ['0', '1', 'x']},
    {'categoryId': categoryIds[1], 'questionText': 'Производная от x^2?', 'correctAnswer': '2x', 'options': ['x', '2x', 'x^2']},
    {'categoryId': categoryIds[1], 'questionText': 'Производная от sin(x)?', 'correctAnswer': 'cos(x)', 'options': ['sin(x)', 'cos(x)', '-cos(x)']},
    {'categoryId': categoryIds[1], 'questionText': 'Производная от e^x?', 'correctAnswer': 'e^x', 'options': ['e^x', 'e', 'x']},
    {'categoryId': categoryIds[1], 'questionText': 'Производная от ln(x)?', 'correctAnswer': '1/x', 'options': ['1/x', 'ln(x)', 'x']},
    {'categoryId': categoryIds[1], 'questionText': 'Производная от cos(x)?', 'correctAnswer': '-sin(x)', 'options': ['sin(x)', '-sin(x)', 'cos(x)']},
    {'categoryId': categoryIds[1], 'questionText': 'Производная от x^3?', 'correctAnswer': '3x^2', 'options': ['x^2', '3x^2', '3x']},
    {'categoryId': categoryIds[1], 'questionText': 'Производная от 1/x?', 'correctAnswer': '-1/x^2', 'options': ['1/x^2', '-1/x^2', '1/x']},

    // Вопросы для категории Геометрия
    {'categoryId': categoryIds[2], 'questionText': 'Что такое треугольник?', 'correctAnswer': 'Фигура с тремя сторонами', 'options': ['Фигура с четырьмя сторонами', 'Фигура с тремя сторонами', 'Фигура с пятью сторонами']},
    {'categoryId': categoryIds[2], 'questionText': 'Сколько градусов в прямом угле?', 'correctAnswer': '90', 'options': ['60', '90', '120']},
    {'categoryId': categoryIds[2], 'questionText': 'Что такое гипотенуза?', 'correctAnswer': 'Самая длинная сторона прямоугольного треугольника', 'options': ['Самая короткая сторона треугольника', 'Самая длинная сторона прямоугольного треугольника', 'Сторона треугольника']},
    {'categoryId': categoryIds[2], 'questionText': 'Что такое радиус?', 'correctAnswer': 'Расстояние от центра до края круга', 'options': ['Расстояние от края до края круга', 'Расстояние от центра до края круга', 'Расстояние от центра до центра']},
    {'categoryId': categoryIds[2], 'questionText': 'Что такое квадрат?', 'correctAnswer': 'Фигура с четырьмя равными сторонами и углами', 'options': ['Фигура с тремя сторонами', 'Фигура с четырьмя равными сторонами и углами', 'Фигура с пятью сторонами']},
    {'categoryId': categoryIds[2], 'questionText': 'Что такое прямоугольник?', 'correctAnswer': 'Фигура с четырьмя сторонами и четырьмя прямыми углами', 'options': ['Фигура с тремя сторонами', 'Фигура с четырьмя сторонами и четырьмя прямыми углами', 'Фигура с пятью сторонами']},
    {'categoryId': categoryIds[2], 'questionText': 'Что такое ромб?', 'correctAnswer': 'Фигура с четырьмя равными сторонами', 'options': ['Фигура с тремя сторонами', 'Фигура с четырьмя равными сторонами', 'Фигура с пятью сторонами']},
    {'categoryId': categoryIds[2], 'questionText': 'Что такое параллелограмм?', 'correctAnswer': 'Фигура с противоположными параллельными сторонами', 'options': ['Фигура с тремя сторонами', 'Фигура с противоположными параллельными сторонами', 'Фигура с пятью сторонами']},
    {'categoryId': categoryIds[2], 'questionText': 'Что такое трапеция?', 'correctAnswer': 'Фигура с одной парой параллельных сторон', 'options': ['Фигура с тремя сторонами', 'Фигура с одной парой параллельных сторон', 'Фигура с пятью сторонами']},
    {'categoryId': categoryIds[2], 'questionText': 'Что такое круг?', 'correctAnswer': 'Фигура без сторон и углов', 'options': ['Фигура с тремя сторонами', 'Фигура с четырьмя сторонами', 'Фигура без сторон и углов']},

    // Вопросы для категории Дошкольники
    {'categoryId': categoryIds[3], 'questionText': 'Какого цвета небо?', 'correctAnswer': 'Голубое', 'options': ['Зеленое', 'Голубое', 'Красное']},
    {'categoryId': categoryIds[3], 'questionText': 'Сколько лап у собаки?', 'correctAnswer': '4', 'options': ['2', '4', '6']},
    {'categoryId': categoryIds[3], 'questionText': 'Какой формы солнце?', 'correctAnswer': 'Круглое', 'options': ['Квадратное', 'Круглое', 'Треугольное']},
    {'categoryId': categoryIds[3], 'questionText': 'Какого цвета трава?', 'correctAnswer': 'Зеленая', 'options': ['Синяя', 'Зеленая', 'Желтая']},
    {'categoryId': categoryIds[3], 'questionText': 'Сколько пальцев на одной руке?', 'correctAnswer': '5', 'options': ['4', '5', '6']},
    {'categoryId': categoryIds[3], 'questionText': 'Какой формы яблоко?', 'correctAnswer': 'Круглое', 'options': ['Квадратное', 'Круглое', 'Треугольное']},
    {'categoryId': categoryIds[3], 'questionText': 'Какого цвета банан?', 'correctAnswer': 'Желтый', 'options': ['Красный', 'Желтый', 'Синий']},
    {'categoryId': categoryIds[3], 'questionText': 'Сколько колес у велосипеда?', 'correctAnswer': '2', 'options': ['1', '2', '3']},
    {'categoryId': categoryIds[3], 'questionText': 'Какого цвета снег?', 'correctAnswer': 'Белый', 'options': ['Черный', 'Белый', 'Красный']},
    {'categoryId': categoryIds[3], 'questionText': 'Сколько глаз у человека?', 'correctAnswer': '2', 'options': ['1', '2', '3']},

    // Вопросы для категории Начальная школа
    {'categoryId': categoryIds[4], 'questionText': 'Сколько будет 1+1?', 'correctAnswer': '2', 'options': ['1', '2', '3']},
    {'categoryId': categoryIds[4], 'questionText': 'Сколько будет 2*2?', 'correctAnswer': '4', 'options': ['3', '4', '5']},
    {'categoryId': categoryIds[4], 'questionText': 'Сколько будет 3-1?', 'correctAnswer': '2', 'options': ['1', '2', '3']},
    {'categoryId': categoryIds[4], 'questionText': 'Сколько будет 4/2?', 'correctAnswer': '2', 'options': ['1', '2', '3']},
    {'categoryId': categoryIds[4], 'questionText': 'Сколько будет 5+0?', 'correctAnswer': '5', 'options': ['4', '5', '6']},
    {'categoryId': categoryIds[4], 'questionText': 'Сколько будет 6-3?', 'correctAnswer': '3', 'options': ['2', '3', '4']},
    {'categoryId': categoryIds[4], 'questionText': 'Сколько будет 7+1?', 'correctAnswer': '8', 'options': ['7', '8', '9']},
    {'categoryId': categoryIds[4], 'questionText': 'Сколько будет 8/2?', 'correctAnswer': '4', 'options': ['3', '4', '5']},
    {'categoryId': categoryIds[4], 'questionText': 'Сколько будет 9-5?', 'correctAnswer': '4', 'options': ['3', '4', '5']},
    {'categoryId': categoryIds[4], 'questionText': 'Сколько будет 10-7?', 'correctAnswer': '3', 'options': ['2', '3', '4']},
  ];

  for (var question in questions) {
    await firestore.collection('questions').add(question);
  }

  print('Данные успешно добавлены в Firestore');
}
