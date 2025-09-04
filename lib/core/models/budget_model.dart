import 'package:cloud_firestore/cloud_firestore.dart';

class Budget {
  final String id;
  final String title;
  final double amount;
  final DateTime createdAt;

  Budget({
    required this.id,
    required this.title,
    required this.amount,
    required this.createdAt,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'createdAt': createdAt,
    };
  }

  factory Budget.fromMap(Map<String, dynamic> map) {
    return Budget(
      id: map['id'],
      title: map['title'],
      amount: (map['amount'] as num).toDouble(),
      createdAt: (map['createdAt'] as Timestamp).toDate(),
    );
  }
}
