import 'package:flutter/material.dart';
import 'package:flutter_final_project/constant/sizes.dart';

class EmojiButton extends StatelessWidget {
  final String emoji;
  final void Function() onTap;
  const EmojiButton({
    super.key,
    required this.emoji,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(
          right: Sizes.size8,
        ),
        padding: const EdgeInsets.all(Sizes.size10),
        decoration: BoxDecoration(
          color: Colors.white,
          border: const Border(
            bottom: BorderSide(
              width: 4.0,
              color: Colors.black,
            ),
            top: BorderSide(
              width: 1,
              color: Colors.black,
            ),
            right: BorderSide(
              width: 1,
              color: Colors.black,
            ),
            left: BorderSide(
              width: 1,
              color: Colors.black,
            ),
          ),
          borderRadius: BorderRadius.circular(Sizes.size8),
        ),
        child: Text(
          emoji,
          style: const TextStyle(
            fontSize: Sizes.size18,
          ),
        ),
      ),
    );
  }
}
