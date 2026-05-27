import 'package:flutter/material.dart';

class FooterButtons extends StatelessWidget {
  final VoidCallback onLoginPressed;
  final VoidCallback onCreateAccountPressed;
  final String message_button_primary;
  final String message_button_secondary;

  const FooterButtons({
    super.key,
    required this.onLoginPressed,
    required this.onCreateAccountPressed,
    required this.message_button_primary,
    required this.message_button_secondary,
  });

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24.0),
      child: Column(
        children: [
          ElevatedButton(
              onPressed: onLoginPressed,
              style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50)
              ),
              child: Text(message_button_primary),
          ),

          const SizedBox(height: 16.0),

          TextButton(
              onPressed: onCreateAccountPressed,
              child: Text(
                message_button_secondary,
                style: TextStyle(
                  decoration: TextDecoration.underline,
                ),
              ))
        ],
      ),
    );

  }
}