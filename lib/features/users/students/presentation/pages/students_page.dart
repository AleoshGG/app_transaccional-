import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../providers/student_ui_state.dart';
import '../widgets/student_card.dart';
import '../widgets/add_student.dart';
import '../widgets/student_form.dart';

class StudentsPage extends StatefulWidget {
  const StudentsPage({super.key});

  @override
  State<StudentsPage> createState() => _StudentsPageState();
}

class _StudentsPageState extends State<StudentsPage> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<StudentProvider>().loadStudents();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<StudentProvider>().state;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Estudiantes'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: state.status == StudentStatus.loading
            ? const Center(child: CircularProgressIndicator())
            : state.status == StudentStatus.error
                ? Center(child: Text(state.errorMessage ?? 'Error al cargar'))
                : state.students.isEmpty
                    ? const Center(child: Text('No hay estudiantes registrados'))
                    : ListView.builder(
                        itemCount: state.students.length,
                        itemBuilder: (context, index) {
                          final student = state.students[index];
                          return Padding(
                            padding: const EdgeInsets.only(bottom: 16.0),
                            child: StudentCard(
                              id: student.id,
                              name: student.name,
                              email: student.email,
                              institution: student.university,
                              isActive: student.active,
                            ),
                          );
                        },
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

