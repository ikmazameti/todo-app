import 'package:todo/src/domain/repositories/post_repository.dart';

import '../../entities/post.dart';

class GetPosts {
  final PostRepository repo;

  GetPosts(this.repo);

  Future<List<Post>> call() async {
    return await repo.fetchPosts();
  }
}
