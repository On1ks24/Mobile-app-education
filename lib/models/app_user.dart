class AppUser {
  final String id;
  final String email;
  final String username;
  final int score;
  final int level;
  final String? avatarUrl; // Добавим опциональное поле для аватара

  AppUser({
    required this.id,
    required this.email,
    required this.username,
    this.score = 0,
    this.level = 1,
    this.avatarUrl, // Новое поле
  });

  factory AppUser.fromFirestore(Map<String, dynamic> data, String id) {
    return AppUser(
      id: id,
      email: data['email'] ?? "",
      username: data['username'] ?? "",
      score: data['score'] ?? 0,
      level: data['level'] ?? 1,
      avatarUrl: data['avatarUrl'], // Получаем URL аватара из Firestore
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'username': username,
      'score': score,
      'level': level,
      'avatarUrl': avatarUrl, // Сохраняем URL аватара
    };
  }
}
