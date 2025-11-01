import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';

class FirestoreService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;

  // =========================
  // 🔹 USUARIOS
  // =========================

  Stream<QuerySnapshot> getUsersStream() {
    return _firestore.collection('users').snapshots();
  }

  Future<DocumentSnapshot?> getCurrentUserData() async {
    final user = _auth.currentUser;
    if (user == null) return null;
    return await _firestore.collection('users').doc(user.uid).get();
  }

  Future<void> deleteUser(String userId) async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) {
      throw Exception('No hay usuario autenticado.');
    }

    final currentUserDoc =
        await _firestore.collection('users').doc(currentUser.uid).get();

    final role = currentUserDoc.get('role');
    if (role != 'admin') {
      throw Exception('No tienes permisos suficientes para eliminar usuarios.');
    }

    await _firestore.collection('users').doc(userId).delete();
  }

  Future<void> updateUserData(String uid, Map<String, dynamic> data) async {
    await _firestore.collection('users').doc(uid).update(data);
  }

  Future<List<Map<String, dynamic>>> getUsersByRole(String role) async {
    final snapshot =
        await _firestore.collection('users').where('role', isEqualTo: role).get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }

  // =========================
  // 🔹 CLASES (ADMIN)
  // =========================

  Future<void> createClass({
    required String className,
    required String teacherId,
    required String description,
  }) async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) throw Exception('No hay usuario autenticado.');

    final currentUserDoc =
        await _firestore.collection('users').doc(currentUser.uid).get();
    final role = currentUserDoc.get('role');

    if (role != 'admin') {
      throw Exception('No tienes permisos para crear clases.');
    }

    await _firestore.collection('classes').add({
      'className': className,
      'teacherId': teacherId,
      'description': description,
      'createdAt': FieldValue.serverTimestamp(),
    });
  }

  Stream<QuerySnapshot> getClassesStream() {
    return _firestore
        .collection('classes')
        .orderBy('createdAt', descending: true)
        .snapshots();
  }

  Future<void> updateClass(String classId, Map<String, dynamic> data) async {
    await _firestore.collection('classes').doc(classId).update(data);
  }

  Future<void> deleteClass(String classId) async {
    final currentUser = _auth.currentUser;
    if (currentUser == null) throw Exception('No hay usuario autenticado.');

    final currentUserDoc =
        await _firestore.collection('users').doc(currentUser.uid).get();
    final role = currentUserDoc.get('role');

    if (role != 'admin') {
      throw Exception('No tienes permisos para eliminar clases.');
    }

    await _firestore.collection('classes').doc(classId).delete();
  }

  Future<List<Map<String, dynamic>>> getClassesByTeacher(String teacherId) async {
    final snapshot = await _firestore
        .collection('classes')
        .where('teacherId', isEqualTo: teacherId)
        .get();
    return snapshot.docs.map((doc) => doc.data()).toList();
  }
}
