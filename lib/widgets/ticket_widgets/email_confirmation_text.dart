import 'package:flutter/material.dart';

class EmailConfirmationText extends StatelessWidget {
  final String email;

  const EmailConfirmationText({super.key, required this.email});

  @override
  Widget build(BuildContext context) {
    return RichText(
      textAlign: TextAlign.center,
      text: TextSpan(
        style: const TextStyle(
          fontSize: 16,
          fontFamily: 'Inconsolata',
          height: 1.4,
        ),
        children: [
          const TextSpan(
            text: "We've emailed your ticket to\n",
            style: TextStyle(color: Colors.white70),
          ),
          TextSpan(
            text: email,
            style: const TextStyle(color: Color(0xFFFF6B6B)),
          ),
          const TextSpan(
            text: ' and will send\nupdates in the run up to the event.',
            style: TextStyle(color: Colors.white70),
          ),
        ],
      ),
    );
  }
}
