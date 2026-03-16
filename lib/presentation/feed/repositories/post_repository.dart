import 'dart:convert';
import 'package:http/http.dart' as http;

import '../model/post.dart';

class PostRepository {

  Future<List<Post>> fetchPosts({required int page, int limit = 10}) async {

    // ⏳ Simulate network delay (challenge requirement)
    await Future.delayed(const Duration(milliseconds: 1500));

    final url =
        "https://picsum.photos/v2/list?page=$page&limit=$limit";

    final response = await http.get(Uri.parse(url));

    if (response.statusCode != 200) {
      throw Exception("Failed to load posts");
    }

    final List data = jsonDecode(response.body);

    return data.map((e) => Post.fromJson(e)).toList();
  }
}