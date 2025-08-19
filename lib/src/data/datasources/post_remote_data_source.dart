import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/post_model.dart';

const baseUrl = 'https://jsonplaceholder.typicode.com/posts';

abstract class PostRemoteDataSource {
  Future<List<PostModel>> fetchPosts();

  Future<PostModel> addPost(PostModel post);

  Future<void> updatePost(PostModel post);

  Future<void> deletePost(int id);
}

class PostRemoteDataSourceImpl implements PostRemoteDataSource {
  final http.Client client;

  PostRemoteDataSourceImpl(this.client);

  @override
  Future<List<PostModel>> fetchPosts() async {
    final res = await client.get(Uri.parse(baseUrl));
    final List list = jsonDecode(res.body);
    return list.map((j) => PostModel.fromJson(j)).toList();
  }

  @override
  Future<PostModel> addPost(PostModel post) async {
    final res = await client.post(
      Uri.parse(baseUrl),
      body: jsonEncode(post.toJson()),
      headers: {'Content-Type': 'application/json'},
    );
    return PostModel.fromJson(jsonDecode(res.body));
  }

  @override
  Future<void> updatePost(PostModel post) async {
    await client.put(
      Uri.parse('$baseUrl/${post.id}'),
      body: jsonEncode(post.toJson()),
      headers: {'Content-Type': 'application/json'},
    );
  }

  @override
  Future<void> deletePost(int id) async {
    await client.delete(Uri.parse('$baseUrl/$id'));
  }
}
