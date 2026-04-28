import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/student_model.dart';

class StudentController {
  final CollectionReference _studentsCollection =
  FirebaseFirestore.instance.collection('students');

  Stream<List<StudentModel>> getStudentsStream() {
    return _studentsCollection
        .orderBy('name')
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => StudentModel.fromDocument(doc))
        .toList());
  }

  Future<void> addStudent(String name, int age, String major) async {
    await _studentsCollection.add({
      'name': name.trim(),
      'age': age,
      'major': major.trim(),
    });
  }

  Future<void> deleteStudent(String id) async {
    await _studentsCollection.doc(id).delete();
  }
}