import 'package:http/http.dart' as http;
import 'dart:convert';
import 'package:untitled/models/post_model.dart';

class ApiServices {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';

  Future<List<PostModel>> getPosts() async {
    final Uri url = Uri.parse('$baseUrl/posts');
    final http.Response response = await http.get(url);

    if (response.statusCode == 200) {
      final List<dynamic> jsonList = json.decode(response.body);
      return jsonList.map((item)=> PostModel.fromJson(item)).toList();
    }else {
      throw Exception('Failed to load posts');
    }
  }


  Future<PostModel> getPostById(int id) async {
    final Uri url = Uri.parse('$baseUrl/posts/$id');
    final http.Response response = await http.get(url);
    if (response.statusCode == 200) {
      final Map<String, dynamic> jsonMap = json.decode(response.body);
      return PostModel.fromJson(jsonMap);
    }
    else{
      throw Exception('Failed to load post');

    }
  }

  Future<PostModel> createPost(PostModel newPost) async {
    final Uri url = Uri.parse('$baseUrl/posts');
    final http.Response response = await http.post(
      url,
      headers: {'Content-Type': 'application/json'},
      body: json.encode(newPost.toJson())
    );
    if(response.statusCode == 201){
      final Map<String, dynamic> jsonMap = jsonDecode(response.body);
      return PostModel.fromJson(jsonMap);
    }else{
      throw Exception('Failed to create post: ${response.statusCode}');
    }
  }
}