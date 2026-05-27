import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:device_preview/device_preview.dart';
import 'package:provider/provider.dart';

import 'core/di/dependencies.dart';
import 'app.dart';

void main() async {
  // Aseguramos que los bindings de Flutter estén inicializados
  // necesario si hay inicializaciones asíncronas antes de runApp
  WidgetsFlutterBinding.ensureInitialized();

  // Inicializamos nuestra inyección de dependencias manual
  await DI.init();

  runApp(
    DevicePreview(
      enabled: kIsWeb,
      builder: (context) => MultiProvider(
        providers: [
          ChangeNotifierProvider(
            create: (_) => DI.authProvider,
          ),
          ChangeNotifierProvider(
            create: (_) => DI.userProvider,
          ),
          ChangeNotifierProvider(
            create: (_) => DI.studentProvider,
          ),
        ],
        child: const MyApp(),
      ),
    )
  );
}
