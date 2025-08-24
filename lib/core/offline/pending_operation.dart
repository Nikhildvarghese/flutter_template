import 'package:uuid/uuid.dart';

class PendingOperation {
  final String id;
  final String type; // CREATE / UPDATE / DELETE
  final String endpoint;
  final Map<String, dynamic> payload;
  final DateTime createdAt;

  PendingOperation({
    String? id,
    required this.type,
    required this.endpoint,
    required this.payload,
    DateTime? createdAt,
  })  : id = id ?? const Uuid().v4(),
        createdAt = createdAt ?? DateTime.now();
}
