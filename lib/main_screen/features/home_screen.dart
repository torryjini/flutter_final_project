import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_final_project/constant/sizes.dart';
import 'package:flutter_final_project/main_screen/widgets/mood_post_tile.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _firestore = FirebaseFirestore.instance.collection("mood_post");

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: StreamBuilder<QuerySnapshot>(
        stream: _firestore.orderBy('createdAt', descending: true).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          if (snapshot.hasError) {
            return const Center(child: Text("Something went wrong"));
          }

          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return Center(
                child: Text(
              "No posts found",
              style: Theme.of(context).textTheme.titleMedium,
            ));
          }

          var moodPosts = snapshot.data!.docs;

          return ListView.builder(
            padding: const EdgeInsets.only(
              left: Sizes.size36,
              right: Sizes.size36,
              top: Sizes.size40,
            ),
            itemCount: moodPosts.length,
            itemBuilder: (context, index) {
              var post = moodPosts[index];
              var data = post.data() as Map<String, dynamic>;

              var timestamp = data['createdAt'] as int; // int로 변경
              var date = DateTime.fromMillisecondsSinceEpoch(timestamp);
              var now = DateTime.now();
              var difference = now.difference(date);
              var timeAgo = '';

              if (difference.inDays > 0) {
                timeAgo = "${difference.inDays} days ago";
              } else if (difference.inHours > 0) {
                timeAgo = "${difference.inHours} hours ago";
              } else {
                timeAgo = "${difference.inMinutes} minutes ago";
              }

              return MoodPostTile(
                data: data,
                timeAgo: timeAgo,
                docId: post.id,
              );
            },
          );
        },
      ),
    );
  }
}
