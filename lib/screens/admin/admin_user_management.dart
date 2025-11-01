import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:eamut/constants/constants.dart';
import 'package:eamut/services/auth_service.dart';

class AdminUserManagement extends StatefulWidget {
  const AdminUserManagement({super.key});

  @override
  State<AdminUserManagement> createState() => _AdminUserManagementState();
}

class _AdminUserManagementState extends State<AdminUserManagement> {
  final AuthService _authService = AuthService();
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  String _selectedRole = 'teacher';
  bool _isLoading = false;

  // --------- CREATE USER ----------
  Future<void> _createUser() async {
    final name = _nameController.text.trim();
    final email = _emailController.text.trim();
    final password = _passwordController.text.trim();

    if (name.isEmpty || email.isEmpty || password.isEmpty) {
      _snack('Por favor, completá todos los campos');
      return;
    }

    setState(() => _isLoading = true);

    try {
      await _authService.registerUser(
        name: name,               // <-- tu AuthService admite 'name'
        email: email,
        password: password,
        role: _selectedRole,
      );

      _snack('Usuario creado correctamente');

      // limpiar campos
      _nameController.clear();
      _emailController.clear();
      _passwordController.clear();
      setState(() {}); // fuerza reconstrucción del form si es necesario
    } catch (e) {
      _snack('Error: $e');
    } finally {
      setState(() => _isLoading = false);
    }
  }

  // --------- DELETE USER ----------
  Future<void> _deleteUser(String uid) async {
    try {
      await _firestore.collection('users').doc(uid).delete();
      _snack('Usuario eliminado');
    } catch (e) {
      _snack('Error al eliminar: $e');
    }
  }

  void _snack(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(msg)));
  }

  // --------- STREAMS ----------
  Stream<QuerySnapshot<Map<String, dynamic>>> _usersByRole(String role) {
    return _firestore.collection('users').where('role', isEqualTo: role).snapshots();
  }

  Widget _buildUserList(String role, String title, IconData icon, Color color) {
    return StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
      stream: _usersByRole(role),
      builder: (context, snap) {
        if (snap.connectionState == ConnectionState.waiting) {
          return const Padding(
            padding: EdgeInsets.all(12),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (!snap.hasData || snap.data!.docs.isEmpty) {
          return Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text('No hay usuarios con rol $role', style: BrandTextStyles.bodySecondary),
          );
        }

        final docs = snap.data!.docs;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 12),
            Text(title, style: BrandTextStyles.sectionTitle),
            const SizedBox(height: 8),
            ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: docs.length,
              itemBuilder: (context, i) {
                final data = docs[i].data();
                final uid = docs[i].id;
                final name = (data['name'] ?? 'Sin nombre').toString();
                final email = (data['email'] ?? '').toString();

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ListTile(
                    leading: Icon(icon, color: color),
                    title: Text(name),
                    subtitle: Text(email),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => _deleteUser(uid),
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Gestión de Usuarios'),
        backgroundColor: BrandColors.blue,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppLayout.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Crear nuevo usuario', style: BrandTextStyles.headline),
            const SizedBox(height: 12),

            // Nombre
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Nombre completo',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),

            // Email
            TextField(
              controller: _emailController,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(
                labelText: 'Correo electrónico',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),

            // Password
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Contraseña',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 8),

            // Rol
            DropdownButtonFormField<String>(
              // evitar warning deprecado: usar initialValue
              initialValue: _selectedRole,
              items: const [
                DropdownMenuItem(value: 'teacher', child: Text('Profesor')),
                DropdownMenuItem(value: 'student', child: Text('Alumno')),
              ],
              decoration: const InputDecoration(
                labelText: 'Rol',
                border: OutlineInputBorder(),
              ),
              onChanged: (value) {
                if (value != null) setState(() => _selectedRole = value);
              },
            ),
            const SizedBox(height: 12),

            // Botón crear
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: _isLoading ? null : _createUser,
                icon: _isLoading
                    ? const SizedBox(
                        width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white))
                    : const Icon(Icons.person_add),
                label: Text(_isLoading ? 'Creando...' : 'Crear usuario'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: BrandColors.blue,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 14),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppLayout.radius),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 24),
            const Divider(thickness: 1),

            // Listas en tiempo real
            _buildUserList('teacher', 'Profesores', Icons.school, Colors.deepPurple),
            const SizedBox(height: 12),
            _buildUserList('student', 'Alumnos', Icons.person, Colors.blueGrey),
          ],
        ),
      ),
    );
  }
}
