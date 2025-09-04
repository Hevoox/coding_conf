import 'package:flutter/material.dart';

class CongratulationsText extends StatelessWidget {
  final String firstName;

  const CongratulationsText({super.key, required this.firstName});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          fontFamily: 'Inconsolata',
          height: 1.3,
        ),
        children: [
          const TextSpan(
            text: 'Congrats, ',
            style: TextStyle(color: Colors.white),
          ),
          TextSpan(
            text: firstName,
            style: const TextStyle(color: Color(0xFFFF6B6B)),
          ),
          const TextSpan(
            text: '!\nYour ticket is ready.',
            style: TextStyle(color: Colors.white),
          ),
        ],
      ),
    );
  }
}
