import 'package:app_transaccional/features/users/students/presentation/pages/students_page.dart';
import 'package:app_transaccional/shared/widgets/custom_text_field.dart';
import 'package:flutter/material.dart';

import '../../../../shared/widgets/footer_buttons.dart';
import '../../../../shared/widgets/header_logo.dart';

class SignInPage extends StatelessWidget {
  const SignInPage({super.key});

  @override
  Widget build(BuildContext context) {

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
                  const CustomTextField(
                      labelText: 'Correo electrónico'
                  ),
                  const CustomTextField(
                    labelText: "Contraseña",
                    obscureText: true,
                  ),
                  const SizedBox(height: 32.0,),
                  FooterButtons(
                    onLoginPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(builder: (context) => const StudentsPage()),
                      );
                    },
                    onCreateAccountPressed: () {
                      // Inserte lógica de navegación aquí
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