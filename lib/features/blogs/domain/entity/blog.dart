class Blog {
  final String id;
  final String poster_id;
  final String title;
  final String content;
  final String image_url;
  final List<String> topic;
  final DateTime updated_at;
  final String? userName;

  Blog(
    this.id,
    this.poster_id,
    this.title,
    this.content,
    this.image_url,
    this.topic,
    this.updated_at,
    this.userName,
  );
}
