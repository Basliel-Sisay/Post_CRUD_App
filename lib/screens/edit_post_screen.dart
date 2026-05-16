import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/post.dart';
import '../providers/post_provider.dart';

class EditPostScreen extends StatefulWidget{
  final Post? post; 

  const EditPostScreen({super.key, this.post});

  @override
  State<EditPostScreen> createState() => _EditPostScreenState();
}

class _EditPostScreenState extends State<EditPostScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleController = TextEditingController();
  final _bodyController = TextEditingController();

  @override
  void initState(){
    super.initState();
    if (widget.post != null){
      _titleController.text = widget.post!.title;
      _bodyController.text = widget.post!.body;
    } else {

    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _bodyController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context){
    final postProvider = Provider.of<PostProvider>(context);
    bool isEditing = false;
    if (widget.post != null){
      isEditing = true;
    } else{
      isEditing = false;
    }
    String appBarTitleText = '';
    String submitButtonText = '';
    String successSnackBarText = '';
    if (isEditing == true){
      appBarTitleText = 'Edit Post';
      submitButtonText = 'Update Post';
      successSnackBarText = 'Post is updated successfully';
    } else{
      appBarTitleText = 'Create Post';
      submitButtonText = 'Save Post';
      successSnackBarText = 'Post is created successfully';
    }
    return Scaffold(
      appBar: AppBar(
        title: Text(appBarTitleText),
        foregroundColor: Colors.white,
        backgroundColor: Colors.green,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: const InputDecoration(
                  labelText: 'Title',
                  border: OutlineInputBorder(),
                ),
                validator: (value){
                  if (value == null || value.isEmpty){
                    return 'can you please enter a title';
                  } else {
                    return null;
                  }
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _bodyController,
                maxLines: 4,
                decoration: const InputDecoration(
                  labelText: 'Body Content',
                  border: OutlineInputBorder(),
                ),
                validator: (value){
                  if (value == null || value.isEmpty){
                    return 'can you please enter some content';
                  } else {
                    return null;
                  }
                },
              ),
              const SizedBox(height: 24),
              if (postProvider.isLoading)
                const CircularProgressIndicator()
              else
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    minimumSize: const Size(double.infinity, 50),
                  ),
                  onPressed: () async{
                    if (_formKey.currentState!.validate()){
                      bool success = false;
                      if (isEditing == true){
                        Post updatedPost = Post(
                          id: widget.post!.id,
                          title: _titleController.text,
                          body: _bodyController.text,
                        );
                        success = await postProvider.editPost(updatedPost);
                      } else{
                        success = await postProvider.addPost(
                          _titleController.text,
                          _bodyController.text,
                        );
                      }
                      if (success == true){
                        if (mounted){
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(successSnackBarText),
                            ),
                          );
                          Navigator.pop(context);
                        }
                      } else{
                        if (mounted){
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Something went wrong can you please try again')),
                          );
                        }
                      }
                    }
                  },
                  child: Text(
                    submitButtonText,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}