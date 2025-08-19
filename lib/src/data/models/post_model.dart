import '../../domain/entities/post.dart';

class PostModel {
  final int id;
  final String title;
  final String body;
  final String userId; // included only if needed for API

  PostModel({
    required this.id,
    required this.title,
    required this.body,
    required this.userId,
  });

  /// Convert JSON → Model
  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      title: json['title'] ?? '',
      body: json['body'] ?? '',
      userId: json['userId'],
    );
  }

  /// Convert Model → JSON
  Map<String, dynamic> toJson() {
    return {  'title': title, 'body': body, 'userId': userId};
  }

  /// Convert to Domain Entity
  Post toEntity() {
    return Post(title: title, body: body, id: id);
  }

}
