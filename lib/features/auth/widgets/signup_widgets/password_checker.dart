import 'package:flutter/material.dart';

class PasswordChecker extends StatelessWidget {
  final String text;
  final bool ok;

  const PasswordChecker({super.key, required this.text, required this.ok});

  @override
  Widget build(BuildContext context) {
    // Implement your password checking logic here
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: Row(
        children: [
          Icon(
            ok ? Icons.check_circle : Icons.cancel,
            color: ok ? Colors.green : Colors.red,
            size: 20,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: TextStyle(color: ok ? Colors.green : Colors.red),
            ),
          ),
        ],
      ),
    );
  }
}
