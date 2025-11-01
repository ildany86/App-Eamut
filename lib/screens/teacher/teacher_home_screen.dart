import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:eamut/constants/constants.dart';
import 'package:eamut/services/auth_service.dart';

class TeacherHomeScreen extends StatefulWidget {
  const TeacherHomeScreen({super.key});

  @override
  State<TeacherHomeScreen> createState() => _TeacherHomeScreenState();
}

class _TeacherHomeScreenState extends State<TeacherHomeScreen> {
  final AuthService _authService = AuthService();
  User? _currentUser;

  @override
  void initState() {
    super.initState();
    _loadCurrentUser();
  }

  void _loadCurrentUser() {
    setState(() {
      _currentUser = _authService.currentUser; // ✅ propiedad correcta
    });
  }

  void _logout() async {
    await _authService.signOut(); // ✅ método correcto
    if (mounted) {
      Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel del Profesor'),
        backgroundColor: BrandColors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
            onPressed: _logout,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppLayout.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bienvenido Profesor 👨‍🏫',
              style: BrandTextStyles.headline,
            ),
            const SizedBox(height: 20),

            if (_currentUser != null)
              Card(
                elevation: 3,
                margin: const EdgeInsets.only(bottom: 20),
                child: ListTile(
                  leading: const Icon(Icons.account_circle, color: BrandColors.blue),
                  title: Text(_currentUser!.email ?? ''),
                  subtitle: Text('ID: ${_currentUser!.uid}'),
                ),
              ),

            const Text(
              'Tus clases asignadas:',
              style: BrandTextStyles.sectionTitle,
            ),
            const SizedBox(height: 12),

            Expanded(
              child: Center(
                child: Text(
                  'No hay clases asignadas actualmente 📘',
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.grey.shade600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            Center(
              child: OutlinedButton.icon(
                icon: const Icon(Icons.logout),
                label: const Text('Cerrar sesión'),
                onPressed: _logout,
                style: OutlinedButton.styleFrom(
                  foregroundColor: BrandColors.blue,
                  side: const BorderSide(color: BrandColors.blue),
                  padding: const EdgeInsets.symmetric(
                    vertical: 14,
                    horizontal: 24,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppLayout.radius),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
