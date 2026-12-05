import 'package:flutter/foundation.dart';

class PostModel {
  final int id;
  final String title;
  final String body;
  final List<dynamic> tags;
  final ReactionModel reaction;
  final int views;
  final int userId;

  new({
    required this.id,
    required this.title,
    required this.body,
    required this.tags,
    required this.reaction,
    required this.views,
    required this.userId,
  });

  factory PostModel.fromJson(Map<String, dynamic> json) {
    return PostModel(
      id: json['id'],
      title: json['title'],
      body: json['body'],
      tags: json['tags'],
      reaction: ReactionModel.fromJson(json['reactions']),
      views: json['views'],
      userId: json['userId'],
    );
  }
}

class ReactionModel {
  final int likes;

  new({required this.likes});

  factory ReactionModel.fromJson(Map<String, dynamic> json) {
    return ReactionModel(likes: json['likes']);
  }
}
