import 'package:flutter/material.dart';
import 'package:flutter_final_project/constant/sizes.dart';

class PinkButton extends StatelessWidget {
  final String title;
  final void Function() onTap;
  const PinkButton({super.key, required this.title, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: Sizes.size12),
              decoration: BoxDecoration(
                color: Theme.of(context).primaryColor,
                border: const Border(
                  top: BorderSide(color: Colors.black, width: 2.5),
                  left: BorderSide(color: Colors.black, width: 2.5),
                  right: BorderSide(color: Colors.black, width: 4.5),
                  bottom: BorderSide(color: Colors.black, width: 4.5),
                ),
                borderRadius: BorderRadius.circular(Sizes.size36),
              ),
              child: Center(
                child: Text(
                  title,
                  style: Theme.of(context).textTheme.labelMedium,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
