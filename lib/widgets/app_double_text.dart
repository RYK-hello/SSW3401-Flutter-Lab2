
import 'package:flutter/material.dart';

class AppDoubleText extends StatelessWidget {
  final String bigText;
  final String smallText;
  final VoidCallback? onTap;

  const AppDoubleText({
    super.key,
    required this.bigText,
    required this.smallText,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          bigText,
          style: const TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
          ),
        ),
        GestureDetector(
          onTap: onTap,
          child: Text(
            smallText,
            style: const TextStyle(
              fontSize: 14,
              color: Color(0xFF526799),
            ),
          ),
        ),
      ],
    );
  }
}
