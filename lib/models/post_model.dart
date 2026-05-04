class PostModel{
  final int userId;
  final int? id;
  final String title;
  final String body;

  PostModel({
    required this.userId,
    this.id,
    required this.title,
    required this.body,
  });

  factory PostModel.fromJson(Map<String, dynamic> data){
    return PostModel(
      userId: data['userId'],
      id: data['id'],
      title: data['title'],
      body: data['body'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'userId': userId,
      'title': title,
      'body': body
    };
  }
}