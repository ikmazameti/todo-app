import '../../domain/entities/post.dart';
import '../../domain/repositories/post_repository.dart';
import '../datasources/post_remote_data_source.dart';
import '../models/post_model.dart';

class PostRepositoryImpl implements PostRepository {
  final PostRemoteDataSource remote;

  PostRepositoryImpl(this.remote);

  @override
  Future<List<Post>> fetchPosts() async {
    final models = await remote.fetchPosts();
    return models.map((m) => m.toEntity()).toList();
  }

  @override
  Future<Post> create(String title, String body) async {
    final model = PostModel(
      title: title,
      body: body,
      userId: '1',
      id: 0, // placeholder for API
    );
    final created = await remote.addPost(model);
    return created.toEntity();
  }

  @override
  Future<void> update(Post post) async {
    final model = PostModel(
      id: post.id,
      title: post.title,
      body: post.body,
      userId: '1', // keep consistent
    );
    await remote.updatePost(model);
  }

  @override
  Future<void> delete(int id) async {
    await remote.deletePost(id);
  }
}
