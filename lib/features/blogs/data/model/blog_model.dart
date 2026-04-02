import 'package:blog_app/features/blogs/domain/entity/blog.dart';

class BlogModel extends Blog {
  BlogModel(
    super.id,
    super.poster_id,
    super.title,
    super.content,
    super.image_url,
    super.topic,
    super.updated_at, super.userName,
  );

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'id': id,
      'poster_id': poster_id,
      'title': title,
      'content': content,
      'image_url': image_url,
      'topic': topic,
      'updated_at': updated_at.toIso8601String(),
    };
  }

  factory BlogModel.fromJson(Map<String, dynamic> map) {
    return BlogModel(
      map['id'] as String,
      map['poster_id'] as String,
      map['title'] as String,
      map['content'] as String,
      map['image_url'] as String,
      List<String>.from(map['topic'] ?? []),
      map['updated_at'] == null
          ? DateTime.now()
          : DateTime.parse(map['updated_at']),
      null
    );
  }

  BlogModel copyWith({
    String? id,
    String? poster_id,
    String? title,
    String? content,
    String? image_url,
    List<String>? topic,
    DateTime? updated_at,
    String? userName,
  }) {
    return BlogModel(
      id ?? this.id,
      poster_id ?? this.poster_id,
      title ?? this.title,
      content ?? this.content,
      image_url ?? this.image_url,
      topic ?? this.topic,
      updated_at ?? this.updated_at,
      userName ?? this.userName,
    );
  }
}
