import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eamut/services/firestore_service.dart';
import 'package:eamut/widgets/custom_input_field.dart';
import 'package:eamut/widgets/custom_button.dart';

class AdminClassManagementScreen extends StatefulWidget {
  const AdminClassManagementScreen({Key? key}) : super(key: key);

  @override
  State<AdminClassManagementScreen> createState() =>
      _AdminClassManagementScreenState();
}

class _AdminClassManagementScreenState
    extends State<AdminClassManagementScreen> {
  final FirestoreService _firestoreService = FirestoreService();
  final TextEditingController _classNameController = TextEditingController();
  final TextEditingController _teacherIdController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();

  void _createClass() async {
    final className = _classNameController.text.trim();
    final teacherId = _teacherIdController.text.trim();
    final description = _descriptionController.text.trim();

    if (className.isEmpty || teacherId.isEmpty || description.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Por favor completa todos los campos')),
      );
      return;
    }

    try {
      await _firestoreService.createClass(
        className: className,
        teacherId: teacherId,
        description: description,
      );

      _classNameController.clear();
      _teacherIdController.clear();
      _descriptionController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Clase creada correctamente')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al crear la clase: $e')),
      );
    }
  }

  void _deleteClass(String classId) async {
    try {
      await _firestoreService.deleteClass(classId);
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Clase eliminada correctamente')),
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Error al eliminar la clase: $e')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Clases'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            CustomInputField(
              controller: _classNameController,
              labelText: 'Nombre de la clase',
            ),
            const SizedBox(height: 10),
            CustomInputField(
              controller: _teacherIdController,
              labelText: 'ID del profesor',
            ),
            const SizedBox(height: 10),
            CustomInputField(
              controller: _descriptionController,
              labelText: 'Descripción',
            ),
            const SizedBox(height: 20),
            CustomButton(
              text: 'Crear clase',
              onPressed: _createClass,
            ),
            const SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: _firestoreService.getClassesStream(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Center(child: Text('No hay clases registradas'));
                  }

                  final classes = snapshot.data!.docs;

                  return ListView.builder(
                    itemCount: classes.length,
                    itemBuilder: (context, index) {
                      final classData =
                          classes[index].data() as Map<String, dynamic>;
                      final classId = classes[index].id;

                      return Card(
                        child: ListTile(
                          title: Text(classData['className'] ?? 'Sin nombre'),
                          subtitle: Text(
                            'Profesor: ${classData['teacherId'] ?? 'Desconocido'}\n'
                            'Descripción: ${classData['description'] ?? ''}',
                          ),
                          trailing: IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () => _deleteClass(classId),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
