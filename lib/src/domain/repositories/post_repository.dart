import 'package:todo/src/domain/entities/post.dart';

abstract class PostRepository {
  Future<List<Post>> fetchPosts();

  Future<Post> create(String title, String body);

  Future<void> update(Post post);

  Future<void> delete(int id);
}
