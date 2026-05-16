import 'package:flutter/material.dart';
import '../models/post.dart';
import '../services/api_service.dart';

class PostProvider extends ChangeNotifier{
  final ApiService _apiService = ApiService();
  
  List<Post> _posts = [];
  bool _isLoading = false;
  String _errorMessage = '';

  List<Post> get posts => _posts;
  bool get isLoading => _isLoading;
  String get errorMessage => _errorMessage;

  Future<void> getPosts() async{
    _isLoading = true;
    _errorMessage = '';
    notifyListeners();
    _posts = await _apiService.fetchPosts();
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> addPost(String title, String body) async{
    _isLoading = true;
    notifyListeners();
    
    Post newPost = Post(title: title, body: body);
    Post createdPost = await _apiService.createPost(newPost);
    
    if (createdPost.id != null){
      _posts.insert(0, createdPost);
      _isLoading = false;
      notifyListeners();
      return true;
    } else{
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> editPost(Post post) async{
    _isLoading = true;
    notifyListeners();

    Post updatedPost = await _apiService.updatePost(post);
    int index = _posts.indexWhere((editId) => editId.id == post.id);
    if (index != -1){
      _posts[index] = updatedPost;
      _isLoading = false;
      notifyListeners();
      return true;
    } else{
      _isLoading = false;
      notifyListeners();
      return false;
    }
  }

  Future<bool> removePost(int id) async{
    bool delete = await _apiService.deletePost(id);
    if (delete == true){
      _posts.removeWhere((post) => post.id == id);
      notifyListeners();
      return true;
    } else{
      return false;
    }
  }
}