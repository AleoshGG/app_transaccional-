import 'package:flutter/material.dart';

class StudentStatusIndicator extends StatelessWidget {
  final bool isActive;

  const StudentStatusIndicator({super.key, required this.isActive});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 16.0,
          height: 16.0,
          decoration: BoxDecoration(
            color: isActive ? Colors.green : colorScheme.error,
            shape: BoxShape.circle,
          ),
        ),
        const SizedBox(height: 4.0),
        Text(
          isActive ? 'Activo' : 'Inactivo',
          style: textTheme.labelSmall?.copyWith(
            fontSize: 8.0,
            color: colorScheme.onPrimaryContainer,
          ),
        ),
      ],
    );
  }
}
