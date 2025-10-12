import 'dart:convert';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:http/http.dart' as http;
import '../models/post.dart';

// Provider to fetch posts from JSONPlaceholder API
final postsProvider = FutureProvider<List<Post>>((ref) async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts'),
  );

  if (response.statusCode == 200) {
    final List<dynamic> data = jsonDecode(response.body);
    return data.map((json) => Post.fromJson(json)).toList();
  } else {
    throw Exception('Failed to load posts: ${response.statusCode}');
  }
});

// Provider to fetch a single post by id (optional, for detail view)
final postProvider = FutureProvider.family<Post, int>((ref, id) async {
  final response = await http.get(
    Uri.parse('https://jsonplaceholder.typicode.com/posts/$id'),
  );

  if (response.statusCode == 200) {
    final data = jsonDecode(response.body);
    return Post.fromJson(data);
  } else {
    throw Exception('Failed to load post: ${response.statusCode}');
  }
});
