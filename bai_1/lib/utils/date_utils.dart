import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:intl/intl.dart';

class AppDateUtils {
  /// Định dạng Timestamp sang chuỗi ngày giờ dễ đọc
  static String formatTimestamp(Timestamp timestamp) {
    final DateTime dt = timestamp.toDate();
    final DateFormat formatter = DateFormat('dd/MM/yyyy – HH:mm');
    return formatter.format(dt);
  }
}