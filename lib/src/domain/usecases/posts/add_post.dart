import 'package:todo/src/domain/repositories/post_repository.dart';

import '../../entities/post.dart';

class AddPost {
  final PostRepository repo;

  AddPost(this.repo);

  Future<Post> call(String title, String body) async {
    String trimmedTitle = title.trim();
    String trimmedBody = body.trim();

    if (trimmedTitle.isEmpty || trimmedBody.isEmpty) {
      throw Exception("Title and body cannot be empty");
    }
    return await repo.create(trimmedTitle, trimmedBody);
  }
}
