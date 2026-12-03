import 'package:flutter/material.dart';
import '../controllers/posts_controller.dart';
import 'package:http/http.dart' as http;

import '../models/post.dart';

class PostsPage extends StatefulWidget {
  const PostsPage({super.key});

  @override
  State<PostsPage> createState() => _PostsPageState();
}

class _PostsPageState extends State<PostsPage> {
  final List<Post> posts = [];

  Future<void> getAllPosts() async {
    Uri url = Uri.parse('https://jsonplaceholder.typicode.com/posts');
    var response = await http.get(url);
    print("RESPONSE STATUS CODE=======${response.statusCode}");
    final post = postFromJson(response.body);
    posts.addAll(post);

    setState(() {});
  }

  @override
  void initState() {
    getAllPosts();
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Posts'), backgroundColor: Colors.teal),
      body: ListView.builder(
        itemCount: posts.length,
        itemBuilder: (context, index) {
          final post = posts[index];
          return ListTile(
            leading: CircleAvatar(child: Text('${post.id}')),
            title: Text(post.title!),
            subtitle: Text('User ${post.userId}\n${post.body}'),
            isThreeLine: true,
          );
        },
      ),
    );
  }
}
