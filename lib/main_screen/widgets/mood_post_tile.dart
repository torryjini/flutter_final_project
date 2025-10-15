import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_final_project/constant/gaps.dart';
import 'package:flutter_final_project/constant/sizes.dart';

class MoodPostTile extends StatelessWidget {
  const MoodPostTile({
    super.key,
    required this.data,
    required this.timeAgo,
    required this.docId,
  });

  final Map<String, dynamic> data;
  final String timeAgo;
  final String docId;

  void _showDeleteConfirmationModal(BuildContext context) {
    showModalBottomSheet(
      backgroundColor: Colors.white.withOpacity(0.7),
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Container(
            padding: const EdgeInsets.all(Sizes.size20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(
                  child: Text(
                    'Are you sure you want to do this?',
                    style: TextStyle(
                        fontSize: Sizes.size16, fontWeight: FontWeight.bold),
                  ),
                ),
                Gaps.v20,
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    FractionallySizedBox(
                      widthFactor: 0.8,
                      child: ElevatedButton(
                        onPressed: () {
                          _deletePost();
                          Navigator.pop(context);
                        },
                        child: const Text(
                          'Delete',
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: Sizes.size18,
                          ),
                        ),
                      ),
                    ),
                    Gaps.v12,
                    FractionallySizedBox(
                      widthFactor: 0.8,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.pop(context);
                        },
                        child: const Text(
                          'Cancel',
                          style: TextStyle(
                            color: Colors.black,
                            fontSize: Sizes.size18,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  void _deletePost() async {
    await FirebaseFirestore.instance
        .collection('mood_post')
        .doc(docId)
        .delete();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FractionallySizedBox(
          widthFactor: 1.0,
          child: GestureDetector(
            onTap: () => _showDeleteConfirmationModal(context),
            child: Container(
              padding: const EdgeInsets.only(
                top: Sizes.size12,
                bottom: Sizes.size12,
                left: Sizes.size32,
                right: Sizes.size24,
              ),
              decoration: BoxDecoration(
                color: Theme.of(context).cardColor,
                border: const Border(
                  left: BorderSide(
                    color: Colors.black,
                    width: 4.0,
                  ),
                  right: BorderSide(
                    color: Colors.black,
                    width: 2.5,
                  ),
                  top: BorderSide(
                    color: Colors.black,
                    width: 2.5,
                  ),
                  bottom: BorderSide(
                    color: Colors.black,
                    width: 4.0,
                  ),
                ),
                borderRadius: BorderRadius.circular(
                  Sizes.size24,
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Mood:${data['mood']}\n${data['content']}",
                    style: const TextStyle(
                      color: Colors.black,
                      fontWeight: FontWeight.bold,
                      fontSize: Sizes.size16,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Gaps.v10,
        Text(
          timeAgo,
          style: TextStyle(
            color: Colors.grey.shade600,
          ),
        ),
        Gaps.v20,
      ],
    );
  }
}
