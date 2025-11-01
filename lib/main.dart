import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

// Branding / theme
import 'package:eamut/constants/constants.dart';

// Screens
import 'package:eamut/screens/splash/splash_screen.dart';
import 'package:eamut/screens/auth/login_screen.dart';
import 'package:eamut/screens/auth/register_screen.dart';
import 'package:eamut/screens/admin/admin_home_screen.dart';
import 'package:eamut/screens/admin/admin_user_management.dart';
import 'package:eamut/screens/admin/admin_class_management.dart';
import 'package:eamut/screens/teacher/teacher_home_screen.dart';
import 'package:eamut/screens/student/student_home_screen.dart';
import 'package:eamut/wrappers/auth_wrapper.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const EamutApp());
}

class EamutApp extends StatelessWidget {
  const EamutApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EAMUT',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.themeData, // 👈 usamos tu tema de marca
      home: const SplashScreen(),
      routes: {
        '/login': (context) => const LoginScreen(),
        '/register': (context) => const RegisterScreen(),
        '/authWrapper': (context) => const AuthWrapper(),
        '/adminHome': (context) => AdminHomeScreen(),
        '/adminUsers': (context) => const AdminUserManagement(),
        '/adminClasses': (context) => const AdminClassManagement(),
        '/teacherHome': (context) => const TeacherHomeScreen(),
        '/studentHome': (context) => const StudentHomeScreen(),
      },
    );
  }
}
