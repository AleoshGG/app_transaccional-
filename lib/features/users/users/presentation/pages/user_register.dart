import 'package:app_transaccional/shared/widgets/footer_buttons.dart';
import 'package:app_transaccional/shared/widgets/custom_text_field.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../../../shared/widgets/header_logo.dart';


class UserRegisterPage extends StatelessWidget {
  const UserRegisterPage({super.key});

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
                  const SizedBox(height: 16.0,),
                  const CustomTextField(
                      labelText: 'Correo electrónico'
                  ),
                  const CustomTextField(
                    labelText: "Contraseña",
                    obscureText: true,
                  ),
                  const CustomTextField(
                    labelText: "Confirma la contraseña",
                    obscureText: true,
                  ),
                  const SizedBox(height: 32.0,),
                  FooterButtons(
                    onLoginPressed: () {
                      // Inserte lógica de autenticación aquí
                    },
                    onCreateAccountPressed: () {
                      // Inserte lógica de navegación aquí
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