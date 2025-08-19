import 'package:todo/src/domain/repositories/post_repository.dart';

import '../../entities/post.dart';

class DeletePost {
  final PostRepository repo;

  DeletePost(this.repo);

  Future<void> call(int id ) async {
    return await repo.delete(id);
  }
}
