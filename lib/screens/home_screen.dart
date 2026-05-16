import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/post_provider.dart';
import 'edit_post_screen.dart';

class HomeScreen extends StatefulWidget{
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>{
  @override
  void initState(){
    super.initState();
    Future.delayed(Duration.zero, (){
      Provider.of<PostProvider>(context, listen: false).getPosts();
    });
  }
  @override
  Widget build(BuildContext context){
    final postProvider = Provider.of<PostProvider>(context);
    return Scaffold(
      appBar: AppBar(
        title: const Text('Post App'),
        foregroundColor: Colors.white,
        backgroundColor: Colors.green,
      ),
      body: Builder(
        builder: (context){
          if(postProvider.isLoading && postProvider.posts.isEmpty){
            return const Center(
              child: CircularProgressIndicator(),
            );
          } else if(postProvider.errorMessage.isNotEmpty){
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Text(
                  'Error: ${postProvider.errorMessage}',
                  style: const TextStyle(color: Colors.red, fontSize: 16),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          } else if(postProvider.posts.isEmpty){
            return const Center(
              child: Text('No posts was found, you can add one'),
            );
          } else{
            return ListView.builder(
              itemCount: postProvider.posts.length,
              itemBuilder: (context, index){
                final post = postProvider.posts[index];
                return Card(
                  margin: const EdgeInsets.only(
                    left: 13,
                    right: 13,
                    top:9,
                    bottom:9,
                    ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ListTile(
                        title: Text(
                          post.title,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                        ),
                        subtitle: Text(
                          post.body,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(left: 16.0, right: 16.0, bottom: 12.0),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(255, 236, 164, 30),
                                foregroundColor: Colors.white,
                                minimumSize: const Size(90, 36),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => EditPostScreen(post: post),
                                  ),
                                );
                              },
                              child: const Text('Update'),
                            ),
                            const SizedBox(width: 8),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color.fromARGB(255, 241, 22, 6),
                                foregroundColor: Colors.white,
                                minimumSize: const Size(90, 36),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(6),
                                ),
                              ),
                              onPressed: () async{
                                bool success = await postProvider.removePost(post.id!);
                                if (success == true){
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('Your Post is deleted successfully')),
                                  );
                                } else{
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(content: Text('failed to delete post')),
                                  );
                                }
                              },
                              child: const Text('Delete'),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.green,
        child: const Icon(Icons.add, color: Colors.white),
        onPressed: (){
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const EditPostScreen(),
            ),
          );
        },
      ),
    );
  }
}