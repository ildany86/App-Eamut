import 'package:flutter/material.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:eamut/services/auth_service.dart';

class StudentHomeScreen extends StatefulWidget {
  const StudentHomeScreen({super.key});

  @override
  State<StudentHomeScreen> createState() => _StudentHomeScreenState();
}

class _StudentHomeScreenState extends State<StudentHomeScreen> {
  final AuthService _authService = AuthService();
  String? _studentId;
  String? _studentName;

  @override
  void initState() {
    super.initState();
    _loadStudentInfo();
  }

  Future<void> _loadStudentInfo() async {
    final user = _authService.currentUser;
    if (user != null) {
      final doc = await FirebaseFirestore.instance.collection('users').doc(user.uid).get();
      setState(() {
        _studentId = user.uid;
        _studentName = doc.data()?['name'] ?? 'Estudiante';
      });
    }
  }

  Future<void> _logout() async {
    await _authService.signOut();
    if (mounted) Navigator.pushReplacementNamed(context, '/login');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEEC5D5),
      appBar: AppBar(
        backgroundColor: const Color(0xFFEEC5D5),
        elevation: 0,
        centerTitle: true,
        title: Text(
          'Mis Clases',
          style: const TextStyle(
            fontFamily: 'TTHovesPro',
            fontWeight: FontWeight.bold,
            color: Color(0xFF1C1CEB),
            fontSize: 24,
          ),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.logout, color: Color(0xFF1C1CEB)),
            onPressed: _logout,
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (_studentName != null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 8),
                child: Text(
                  'Hola, $_studentName 👋',
                  style: const TextStyle(
                    fontFamily: 'TTHovesPro',
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                    color: Colors.black87,
                  ),
                ),
              ),
            const SizedBox(height: 10),
            Expanded(
              child: StreamBuilder<QuerySnapshot>(
                stream: FirebaseFirestore.instance
                    .collection('classes')
                    .where('students', arrayContains: _studentId)
                    .snapshots(),
                builder: (context, snapshot) {
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  final classes = snapshot.data!.docs;
                  if (classes.isEmpty) {
                    return const Center(
                      child: Text(
                        'Aún no estás inscrito en ninguna clase',
                        style: TextStyle(
                          fontFamily: 'InstrumentSans',
                          fontSize: 16,
                          color: Colors.black87,
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    itemCount: classes.length,
                    itemBuilder: (context, index) {
                      final data = classes[index].data() as Map<String, dynamic>;
                      return _buildClassCard(data);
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

  Widget _buildClassCard(Map<String, dynamic> data) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.1),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Container(
          width: 50,
          height: 50,
          decoration: BoxDecoration(
            color: const Color(0xFF1C1CEB),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.school, color: Colors.white, size: 28),
        ),
        title: Text(
          data['name'] ?? 'Clase sin nombre',
          style: const TextStyle(
            fontFamily: 'TTHovesPro',
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: Color(0xFF1C1CEB),
          ),
        ),
        subtitle: Text(
          'Profesor: ${data['teacherName'] ?? 'No asignado'}',
          style: const TextStyle(
            fontFamily: 'InstrumentSans',
            fontSize: 15,
            color: Colors.black87,
          ),
        ),
        trailing: const Icon(Icons.arrow_forward_ios_rounded,
            color: Color(0xFF1C1CEB)),
        onTap: () {
          // Aquí podrías abrir la vista detallada de la clase
        },
      ),
    );
  }
}
