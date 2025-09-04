import 'package:budget_manager/core/models/budget_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class BudgetServices {
  final CollectionReference _budgetCollection =
      FirebaseFirestore.instance.collection('budgets');

  Future<void> addBudget(Budget budget) async {
    await _budgetCollection.add({
      'id': budget.id,
      'title': budget.title,
      'amount': budget.amount,
      'createdAt': budget.createdAt,
    });
  }

  Stream<QuerySnapshot> getBudgets() {
    return _budgetCollection.snapshots();
  }
}
