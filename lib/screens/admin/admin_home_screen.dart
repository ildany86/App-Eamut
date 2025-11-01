import 'package:flutter/material.dart';
import 'package:eamut/constants/constants.dart';
import 'package:eamut/services/auth_service.dart';
import 'package:eamut/screens/admin/admin_user_management.dart';
import 'package:eamut/screens/admin/admin_class_management.dart';

class AdminHomeScreen extends StatelessWidget {
  AdminHomeScreen({super.key});

  final AuthService _authService = AuthService();

  void _logout(BuildContext context) async {
    await _authService.signOut(); // ✅ Método correcto
    Navigator.pushNamedAndRemoveUntil(context, '/login', (route) => false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Panel de Administración'),
        backgroundColor: BrandColors.blue,
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.logout),
            tooltip: 'Cerrar sesión',
            onPressed: () => _logout(context),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(AppLayout.padding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'Bienvenido Administrador 👋',
              style: BrandTextStyles.headline,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 30),

            // Botón: Gestión de Usuarios
            ElevatedButton.icon(
              icon: const Icon(Icons.group),
              label: const Text('Gestión de Usuarios'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AdminUserManagement()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: BrandColors.blue,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppLayout.radius),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Botón: Gestión de Clases
            ElevatedButton.icon(
              icon: const Icon(Icons.class_),
              label: const Text('Gestión de Clases'),
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) => const AdminClassManagement()),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: BrandColors.orange,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppLayout.radius),
                ),
              ),
            ),
            const SizedBox(height: 20),

            // Botón: Cerrar sesión (opcional duplicado abajo)
            OutlinedButton.icon(
              icon: const Icon(Icons.logout),
              label: const Text('Cerrar sesión'),
              onPressed: () => _logout(context),
              style: OutlinedButton.styleFrom(
                foregroundColor: BrandColors.blue,
                side: const BorderSide(color: BrandColors.blue, width: 1.5),
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppLayout.radius),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
