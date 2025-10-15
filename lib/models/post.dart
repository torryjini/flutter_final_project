class PostModel {
  final String content;
  final String mood;
  final String userId;
  final int createdAt;

  PostModel({
    required this.content,
    required this.mood,
    required this.userId,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      "content": content,
      "mood": mood,
      "userId": userId,
      "createdAt": createdAt,
    };
  }
}
