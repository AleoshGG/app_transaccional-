import 'package:flutter/material.dart';
import '../widgets/student_card.dart';
import '../widgets/add_student.dart';
import '../widgets/student_form.dart';

class StudentsPage extends StatelessWidget {
  const StudentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Estudiantes'),
        centerTitle: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          children: [
            StudentCard(
              name: 'Alexis Guzmán González',
              email: '233333@ids.upchiapas.edu.mx',
              institution: 'UNIVERSIDAD POLITÉCNICA DE CHIAPAS.',
              isActive: false,
            ),
            SizedBox(height: 16.0),
            StudentCard(
              name: 'Juan Pérez García',
              email: '211111@ids.upchiapas.edu.mx',
              institution: 'UNIVERSIDAD POLITÉCNICA DE CHIAPAS.',
              isActive: true,
            ),
          ],
        ),
      ),
      floatingActionButton: AddStudent(
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            backgroundColor: Colors.transparent,
            builder: (context) => const StudentForm(title: 'Añadir Estudiante'),
          );
        },
      ),
    );
  }
}
