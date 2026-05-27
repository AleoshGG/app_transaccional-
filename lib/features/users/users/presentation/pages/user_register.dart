import 'package:app_transaccional/shared/widgets/footer_buttons.dart';
import 'package:app_transaccional/shared/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../../shared/widgets/header_logo.dart';
import '../providers/user_provider.dart';
import '../providers/user_ui_state.dart';

class UserRegisterPage extends StatefulWidget {
  const UserRegisterPage({super.key});

  @override
  State<UserRegisterPage> createState() => _UserRegisterPageState();
}

class _UserRegisterPageState extends State<UserRegisterPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  void _onRegisterPressed() async {
    final email = _emailController.text.trim();
    final password = _passwordController.text;
    final confirmPassword = _confirmPasswordController.text;

    if (email.isEmpty || password.isEmpty || confirmPassword.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, completa todos los campos')),
      );
      return;
    }

    final userProvider = context.read<UserProvider>();
    
    // Ejecutamos el registro
    await userProvider.register(email, password, confirmPassword);

    if (!mounted) return;

    final state = userProvider.state;

    if (state.status == UserStatus.success) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('¡Cuenta creada con éxito!')),
      );
      // Navegar de vuelta al login o a la home
      Navigator.pop(context);
    } else if (state.status == UserStatus.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(state.errorMessage ?? 'Error al registrar')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Escuchamos el estado de la UI de Registro
    final userState = context.watch<UserProvider>().state;

    return Scaffold(
      body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const HeaderLogo(),
                  const SizedBox(height: 16.0,),
                  CustomTextField(
                      controller: _emailController,
                      labelText: 'Correo electrónico'
                  ),
                  CustomTextField(
                    controller: _passwordController,
                    labelText: "Contraseña",
                    obscureText: true,
                  ),
                  CustomTextField(
                    controller: _confirmPasswordController,
                    labelText: "Confirma la contraseña",
                    obscureText: true,
                  ),
                  const SizedBox(height: 32.0,),
                  
                  if (userState.status == UserStatus.loading)
                    const CircularProgressIndicator()
                  else
                    FooterButtons(
                      onLoginPressed: _onRegisterPressed,
                      onCreateAccountPressed: () {
                        // Navegar a la pantalla de login (pop)
                        Navigator.pop(context);
                      },
                      message_button_primary: "Crear Cuenta",
                      message_button_secondary: "Iniciar Sesión",
                    ),
                ],
              ),
            ),
          )),
    );
  }
}
