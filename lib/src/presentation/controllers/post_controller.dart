import 'package:flutter/foundation.dart';

import '../../domain/entities/post.dart';
import '../../domain/usecases/posts/add_post.dart';
import '../../domain/usecases/posts/get_posts.dart';

class PostController extends ChangeNotifier {
  final GetPosts getPosts;
  final AddPost addPost;

  List<Post> posts = [];
  String? error;

  PostController({required this.getPosts, required this.addPost});

  Future<void> loadPosts() async {
    notifyListeners(); // let UI know we're starting

    try {
      posts = await getPosts();
      error = null;
    } catch (e) {
      error = e.toString();
    }

    notifyListeners(); // let UI refresh
  }

  Future<void> createPost(String title, String body) async {
    try {
      await addPost(title, body);
      await loadPosts(); // refresh list after adding
    } catch (e) {
      error = e.toString();
      notifyListeners();
    }
  }
}
