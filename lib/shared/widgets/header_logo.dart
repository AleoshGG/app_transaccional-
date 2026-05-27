import 'package:flutter/material.dart'; // Cambiado a material.dart

class HeaderLogo extends StatelessWidget {
  const HeaderLogo({super.key});

  @override
  Widget build(BuildContext context) {
    // Obtenemos el esquema de colores y estilos del tema actual
    final theme = Theme.of(context);
    final textTheme = theme.textTheme;
    final colorScheme = theme.colorScheme;

    return Container(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Image.asset(
              'assets/images/logo_app.png',
              height: 180.0,
              width: 180.0,
            ),
            const SizedBox(height: 16.0),
            Text(
              'Library App',
              // Usamos el sistema de tipos de Material 3 (ej: titleLarge)
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: colorScheme.onSurface, // Color dinámico según el tema
              ),
            ),
          ],
        )
    );
  }
}