import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/student_provider.dart';
import '../providers/student_ui_state.dart';

class StudentForm extends StatefulWidget {
  final String title;
  final String? id;
  final String? initialName;
  final String? initialEmail;
  final String? initialUniversity;
  final String? initialStatus;

  const StudentForm({
    super.key,
    required this.title,
    this.id,
    this.initialName,
    this.initialEmail,
    this.initialUniversity,
    this.initialStatus,
  });

  @override
  State<StudentForm> createState() => _StudentFormState();
}

class _StudentFormState extends State<StudentForm> {
  late TextEditingController _nameController;
  late TextEditingController _emailController;
  late String _selectedUniversity;
  late String _selectedStatus;

  final List<String> _universities = [
    'UNIVERSIDAD POLITÉCNICA DE CHIAPAS',
    'OTRA UNIVERSIDAD',
  ];
  final List<String> _statuses = ['Activo', 'Inactivo'];

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.initialName);
    _emailController = TextEditingController(text: widget.initialEmail);
    _selectedUniversity = widget.initialUniversity ?? _universities[0];
    _selectedStatus = widget.initialStatus ?? _statuses[0];
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  void _onSave() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final isActive = _selectedStatus == 'Activo';
    
    if (name.isEmpty || email.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor, completa todos los campos')),
      );
      return;
    }

    final provider = context.read<StudentProvider>();
    
    if (widget.id == null) {
      // Create new student
      await provider.createStudent(
        name: name,
        email: email,
        university: _selectedUniversity,
        active: isActive,
      );
    } else {
      // Update existing student
      await provider.updateStudent(
        id: widget.id!,
        name: name,
        email: email,
        university: _selectedUniversity,
        active: isActive,
      );
    }

    if (!mounted) return;
    
    // Verificamos si hubo un error en la operacion
    if (provider.state.status == StudentStatus.error) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(provider.state.errorMessage ?? 'Error desconocido')),
      );
    } else {
      Navigator.pop(context); // Close the bottom sheet solo si fue exitoso
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final textTheme = theme.textTheme;

    return Container(
      padding: EdgeInsets.only(
        left: 24.0,
        right: 24.0,
        top: 24.0,
        bottom: MediaQuery.of(context).viewInsets.bottom + 24.0,
      ),
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28.0)),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                IconButton(
                  icon: Icon(Icons.arrow_back, color: colorScheme.primary),
                  onPressed: () => Navigator.pop(context),
                ),
                const SizedBox(width: 8.0),
                Text(
                  widget.title,
                  style: textTheme.headlineSmall?.copyWith(
                    color: colorScheme.primary,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24.0),
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nombre del estudiante',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            TextFormField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Correo institucional',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16.0),
            DropdownButtonFormField<String>(
              value: _selectedUniversity,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Universidad',
                border: OutlineInputBorder(),
              ),
              items: _universities.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                  ),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedUniversity = newValue!;
                });
              },
            ),
            const SizedBox(height: 16.0),
            DropdownButtonFormField<String>(
              value: _selectedStatus,
              isExpanded: true,
              decoration: const InputDecoration(
                labelText: 'Estado',
                border: OutlineInputBorder(),
              ),
              items: _statuses.map((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
              onChanged: (newValue) {
                setState(() {
                  _selectedStatus = newValue!;
                });
              },
            ),
            const SizedBox(height: 32.0),
            SizedBox(
              width: double.infinity,
              height: 50.0,
              child: ElevatedButton(
                onPressed: _onSave,
                style: ElevatedButton.styleFrom(
                  backgroundColor: colorScheme.primary,
                  foregroundColor: colorScheme.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8.0),
                  ),
                ),
                child: const Text('Guardar'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
