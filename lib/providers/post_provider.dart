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
    try{
    _posts = await _apiService.fetchPosts();
    }
    catch(e){
      _errorMessage = e.toString();
    }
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

    if(post.id == 101){
      int index = _posts.indexWhere((editId) => editId.id == post.id);
      if(index != -1){
        _posts[index] = post;
        _isLoading = false;
        notifyListeners();
        return true;
      }
      else{
        _isLoading = false;
        notifyListeners();
        return false;
      }
    }
    else{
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
}

  Future<bool> removePost(Post delete) async{
    if(delete.id == 101){
      _posts.removeWhere((posted){
        if(posted.id == delete.id && posted.title == delete.title){
          return true;
        }
        else{
          return false;
        }
      });
      notifyListeners();
      return true;
    }
    else{
      bool deleted = await _apiService.deletePost(delete.id!);
       try{
    
    if (deleted == true){
      _posts.removeWhere((post) => post.id == delete.id);
      notifyListeners();
      return true;
    } else{
      return false;
    }
    }
    catch(e){
      return false;
    }
    }
   
  }
}