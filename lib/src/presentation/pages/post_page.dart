import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../controllers/post_controller.dart';

class PostPage extends StatelessWidget {
  const PostPage({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = context.watch<PostController>();

    return Scaffold(
      // appBar: AppBar(title: const Text("Posts")),
      body: controller.error != null
          ? Center(child: Text("Error: ${controller.error}"))
          : controller.posts.isEmpty
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
        itemCount: controller.posts.length,
        itemBuilder: (context, i) {
          final post = controller.posts[i];
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(post.title),
              subtitle: Text(post.body),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          controller.createPost("New Post", "Hello from Flutter!");
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
