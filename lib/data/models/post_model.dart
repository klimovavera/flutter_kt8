class PostModel {
  final int id;
  final int userId;
  final String title;
  final String body;
  
  PostModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
  });
  
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'] ?? 0,
      userId: json['userId'] ?? 0,
      title: json['title'] ?? '',
      body: json['body'] ?? '',
    );
  }
}