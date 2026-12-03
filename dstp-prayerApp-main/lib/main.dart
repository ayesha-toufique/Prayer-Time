import 'package:api_class/views/prayer_view.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const PostsApp());
}

class PostsApp extends StatelessWidget {
  const PostsApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(title: 'Posts', home: PrayerView(), debugShowCheckedModeBanner: false);
  }
}
