import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/post.dart';

class ApiService {
  final String baseUrl ="https://jsonplaceholder.typicode.com";

Future<List<Post>> fetchPosts() async{
    final response = await http.get(Uri.parse('$baseUrl/posts'));
    if(response.statusCode == 200){
      List<dynamic> jsonData = jsonDecode(response.body);
      return jsonData.map((dynamic posts) => Post.fromJson(posts)).toList();
    } else {
      throw Exception('Failed to load posts');
    }
}
Future<Post> createPost(Post post) async{
    final response = await http.post(
      Uri.parse('$baseUrl/posts'),
      headers:{"Content-Type": "application/json"},
      body: jsonEncode(post.toJson()),
    );

    if(response.statusCode == 201){
      return Post.fromJson(jsonDecode(response.body));
    } else{
      throw Exception('Failed to create post');
    }
}
Future<Post> updatePost(Post post) async{
    final response = await http.put(
      Uri.parse('$baseUrl/posts/${post.id}'),
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(post.toJson()),
    );

    if (response.statusCode == 200){
      return Post.fromJson(jsonDecode(response.body));
    } else{
      throw Exception('Failed to update post');
    }
}
Future<bool> deletePost(int id) async{
    final response = await http.delete(Uri.parse('$baseUrl/posts/$id'));
    return response.statusCode == 200;
  }
}