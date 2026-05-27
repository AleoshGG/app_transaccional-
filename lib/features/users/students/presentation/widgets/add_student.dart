import 'package:flutter/material.dart';

class AddStudent extends StatelessWidget {
  final VoidCallback? onPressed;

  const AddStudent({super.key, this.onPressed});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FloatingActionButton(
      onPressed: onPressed,
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      tooltip: 'Agregar Estudiante',
      child: const Icon(Icons.add),
    );
  }
}
