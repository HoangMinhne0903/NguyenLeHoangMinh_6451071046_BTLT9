import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/task_model.dart';

class TaskController {
  final CollectionReference _tasksCollection =
  FirebaseFirestore.instance.collection('tasks');

  Stream<List<TaskModel>> getTasksStream() {
    return _tasksCollection
        .orderBy('createdAt', descending: true)
        .snapshots()
        .map((snapshot) => snapshot.docs
        .map((doc) => TaskModel.fromDocument(doc))
        .toList());
  }

  /// Thêm task mới vào Firestore
  Future<void> addTask(String title) async {
    await _tasksCollection.add({
      'title': title.trim(),
      'isDone': false,
      'createdAt': Timestamp.now(),
    });
  }

  /// Cập nhật trạng thái isDone của task
  Future<void> toggleTaskDone(String id, bool currentStatus) async {
    await _tasksCollection.doc(id).update({'isDone': !currentStatus});
  }

  /// Xóa task khỏi Firestore
  Future<void> deleteTask(String id) async {
    await _tasksCollection.doc(id).delete();
  }
}