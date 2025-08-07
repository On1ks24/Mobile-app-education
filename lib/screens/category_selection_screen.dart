import 'package:flutter/material.dart';
import '../services/database_service.dart';
import '../models/category.dart';
import 'game_screen.dart';

class CategorySelectionScreen extends StatelessWidget {
  // Цвета для разных категорий (можно заменить на цвета из вашей модели)
  final List<Color> categoryColors = [
    const Color(0xFF6200EE), // фиолетовый
    const Color(0xFF03DAC6), // бирюзовый
    const Color(0xFFBB86FC), // светло-фиолетовый
    const Color(0xFF018786), // тёмно-бирюзовый
    const Color(0xFF3700B3), // тёмно-фиолетовый
    const Color(0xFF03DAC5), // ярко-бирюзовый
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Выберите категорию',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.person),
            onPressed: () => Navigator.pushNamed(context, '/profile'),
          ),
        ],
      ),
      body: StreamBuilder<List<Category>>(
        stream: DatabaseService().getCategories(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                'Ошибка загрузки категорий',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(color: Colors.red),
              ),
            );
          }

          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return Center(child: Text('Нет доступных категорий'));
                }

                final categories = snapshot.data!;
                return Padding(
            padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.9,
          ),
          itemCount: categories.length,
          itemBuilder: (context, index) {
          final category = categories[index];
          final colorIndex = index % categoryColors.length;
          final color = categoryColors[colorIndex];

          return CategoryCard(
          category: category,
          color: color,
          onTap: () {
          Navigator.push(
          context,
          MaterialPageRoute(
          builder: (context) => GameScreen(category: category),
          ),
          );
          },
          );
          },
          ),
          );
        },
      ),
    );
  }
}

class CategoryCard extends StatelessWidget {
  final Category category;
  final Color color;
  final VoidCallback onTap;

  const CategoryCard({
    super.key,
    required this.category,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                color.withOpacity(0.7),
                color.withOpacity(0.9),
              ],
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [

              const SizedBox(height: 12),
              Text(
                category.name,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}