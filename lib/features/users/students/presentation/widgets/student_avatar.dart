import 'package:flutter/material.dart';

class StudentAvatar extends StatelessWidget {
  const StudentAvatar({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return Icon(
      Icons.account_circle,
      color: colorScheme.onPrimaryContainer.withOpacity(0.8),
      size: 48.0,
    );
  }
}
