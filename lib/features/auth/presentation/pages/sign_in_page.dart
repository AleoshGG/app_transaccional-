import 'package:app_transaccional/features/auth/presentation/providers/auth_provider.dart';
import 'package:app_transaccional/features/auth/presentation/providers/auth_ui_state.dart';
import 'package:app_transaccional/features/users/students/presentation/pages/students_page.dart';
import 'package:app_transaccional/features/users/users/presentation/pages/user_register.dart';
import 'package:app_transaccional/shared/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../shared/widgets/footer_buttons.dart';
import '../../../../shared/widgets/header_logo.dart';

class SignInPage extends StatefulWidget {
  const SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _onLoginPressed() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, completa todos los campos')),
      );
      return;
    }

    final authProvider = context.read<AuthProvider>();
    
    // Ejecutamos el caso de uso a través del provider
    await authProvider.login(email, password);

    // Revisamos el estado resultante (si la vista sigue montada)
    if (!mounted) return;

    final state = authProvider.state;

    if (state.status == AuthStatus.success) {
      // Navegación en caso de éxito
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const StudentsPage()),
      );
    } else if (state.status == AuthStatus.error) {
      // Mostrar error proveniente de la API
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.errorMessage ?? 'Error desconocido')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Escuchamos el estado para redibujar la UI (ej. mostrar loader)
    final authState = context.watch<AuthProvider>().state;

    return Scaffold(
      body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const HeaderLogo(),
                  const SizedBox(height: 32.0,),
                  CustomTextField(
                      controller: _emailController,
                      labelText: 'Correo electrónico'
                  ),
                  CustomTextField(
                    controller: _passwordController,
                    labelText: "Contraseña",
                    obscureText: true,
                  ),
                  const SizedBox(height: 32.0,),
                  
                  // Mostramos un loader si está en proceso, o los botones si no
                  if (authState.status == AuthStatus.loading)
                    const CircularProgressIndicator()
                  else
                    FooterButtons(
                      onLoginPressed: _onLoginPressed,
                      onCreateAccountPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (context) => const UserRegisterPage()),
                        );
                      },
                      message_button_primary: "Iniciar Sesión",
                      message_button_secondary: "Crear Cuenta",
                    ),
                ],
              ),
            ),
          )),
    );
  }
}
