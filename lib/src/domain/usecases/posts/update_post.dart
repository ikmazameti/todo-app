import 'package:todo/src/domain/repositories/post_repository.dart';

import '../../entities/post.dart';

class UpdatePost {
  final PostRepository repo;

  UpdatePost(this.repo);

  Future<void> call(Post post) async {
    return await repo.update(post);
  }
}
