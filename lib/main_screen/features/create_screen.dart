import 'package:flutter/material.dart';
import 'package:flutter_final_project/auth/repos/auth_repo.dart';
import 'package:flutter_final_project/auth/widgets/pink_button.dart';
import 'package:flutter_final_project/constant/gaps.dart';
import 'package:flutter_final_project/constant/sizes.dart';
import 'package:flutter_final_project/main_screen/repos/mood_post_repo.dart';
import 'package:flutter_final_project/main_screen/widgets/emoji_button.dart';
import 'package:flutter_final_project/models/post.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

class CreateScreen extends ConsumerStatefulWidget {
  final void Function() onTap;
  const CreateScreen({
    super.key,
    required this.onTap,
  });

  @override
  ConsumerState<CreateScreen> createState() => CreateScreenState();
}

class CreateScreenState extends ConsumerState<CreateScreen> {
  String mood = "";
  final TextEditingController _controller = TextEditingController();

  void _onTapEmoji(String emoji) {
    setState(() {
      mood = emoji;
    });
  }

  void _onPostTap() {
    final user = ref.read(authRepo).user;
    if (mood != "" && _controller.text.isNotEmpty) {
      ref.read(moodPostRepo).saveMood(
            PostModel(
              content: _controller.text,
              mood: mood,
              userId: user!.uid,
              createdAt: DateTime.now().millisecondsSinceEpoch,
            ),
          );
      mood = "";
      _controller.clear();
      widget.onTap();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.only(
          left: Sizes.size36,
          right: Sizes.size36,
          top: Sizes.size40,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "How do you feel?",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Gaps.v14,
                Container(
                  padding: const EdgeInsets.all(
                    Sizes.size10,
                  ),
                  decoration: BoxDecoration(
                    border: const Border(
                      top: BorderSide(
                        width: 3.0,
                        color: Colors.black,
                      ),
                      right: BorderSide(
                        width: 3.0,
                        color: Colors.black,
                      ),
                      left: BorderSide(
                        width: 5.0,
                        color: Colors.black,
                      ),
                      bottom: BorderSide(
                        width: 5.0,
                        color: Colors.black,
                      ),
                    ),
                    borderRadius: BorderRadius.circular(Sizes.size18),
                  ),
                  child: TextField(
                    controller: _controller,
                    minLines: 8,
                    maxLines: 12,
                    decoration: InputDecoration(
                      border: InputBorder.none,
                      hintText: "Write it down here!",
                      hintStyle: TextStyle(
                        color: Colors.grey.shade600,
                        fontSize: Sizes.size16,
                      ),
                    ),
                  ),
                ),
                Gaps.v32,
                Text(
                  "What's your mood? $mood",
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                Gaps.v12,
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    EmojiButton(
                      emoji: "😀",
                      onTap: () {
                        _onTapEmoji("😀");
                      },
                    ),
                    EmojiButton(
                      emoji: "😍",
                      onTap: () {
                        _onTapEmoji("😍");
                      },
                    ),
                    EmojiButton(
                      emoji: "😊",
                      onTap: () {
                        _onTapEmoji("😊");
                      },
                    ),
                    EmojiButton(
                      emoji: "🥳",
                      onTap: () {
                        _onTapEmoji("🥳");
                      },
                    ),
                    EmojiButton(
                      emoji: "😭",
                      onTap: () {
                        _onTapEmoji("😭");
                      },
                    ),
                    EmojiButton(
                      emoji: "🤬",
                      onTap: () {
                        _onTapEmoji("🤬");
                      },
                    ),
                    EmojiButton(
                      emoji: "🫠",
                      onTap: () {
                        _onTapEmoji("🫠");
                      },
                    ),
                    EmojiButton(
                      emoji: "🤮",
                      onTap: () {
                        _onTapEmoji("🤮");
                      },
                    ),
                  ],
                ),
              ],
            ),
            Gaps.v40,
            Center(
              child: FractionallySizedBox(
                widthFactor: 0.5,
                child: PinkButton(
                  title: "Post",
                  onTap: _onPostTap,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
