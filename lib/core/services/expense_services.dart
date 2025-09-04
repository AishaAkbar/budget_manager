import 'package:budget_manager/core/models/category_model.dart';
import 'package:budget_manager/core/models/expense_model.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class ExpenseServices {
  final CollectionReference expenses =
     FirebaseFirestore.instance.collection('expenses');
     final CollectionReference categories = 
     FirebaseFirestore.instance.collection('categories');

     Future<void> addExpenses(Expense expense) async{
      await expenses.add(expense.toMap());
     }
     Stream<List<Expense>> getExpenses() {
    return expenses.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Expense.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }
      Future<void> addCategory(Category category) async {
    await categories.doc(category.id).set(category.toMap());
  }
     Future<void> deleteExpense(String id) async {
    await expenses.doc(id).delete();
}
 Stream<List<Category>> getCategories() {
    return categories.snapshots().map((snapshot) {
      return snapshot.docs.map((doc) {
        return Category.fromMap(doc.data() as Map<String, dynamic>, doc.id);
      }).toList();
    });
  }
}