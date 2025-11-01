import 'package:flutter/material.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:eamut/services/auth_service.dart';
import 'package:eamut/screens/admin/admin_home_screen.dart';
import 'package:eamut/screens/teacher/teacher_home_screen.dart';
import 'package:eamut/screens/student/student_home_screen.dart';
import 'package:eamut/screens/auth/login_screen.dart';

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  Future<Widget> _getHomeScreen() async {
    final authService = AuthService();
    final user = FirebaseAuth.instance.currentUser;

    if (user == null) return const LoginScreen();

    final role = await authService.getUserRole();
    if (role == null) return const LoginScreen(); // ✅ manejo adicional

    switch (role) {
      case 'admin':
        return AdminHomeScreen();
      case 'teacher':
        return const TeacherHomeScreen();
      case 'student':
        return const StudentHomeScreen();
      default:
        return const LoginScreen();
    }
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _getHomeScreen(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            backgroundColor: Colors.white,
            body: Center(child: CircularProgressIndicator()),
          );
        }
        return snapshot.data ?? const LoginScreen();
      },
    );
  }
}
