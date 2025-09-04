import 'package:cloud_firestore/cloud_firestore.dart';

class Expense{
final String id;
final String title;
final double amount;
final DateTime date;
final String categoryId;
Expense({
  required this.id,
  required this.title,
  required this.amount,
  required this.date,
  required this.categoryId,
});
Map<String, dynamic> toMap(){
  return {
    'id': id,
    'title':title,
    'amount':amount,
    'categoryId':categoryId,
    'date':date.toIso8601String(),
  };
}
factory Expense.fromMap(Map<String,dynamic>map, String Id){
  return Expense(id: Id, title: map['title']??'', 
  amount: (map['amount']??0).toDouble(),
   date: (map['date'] as Timestamp).toDate(), 
   categoryId: map['categoryId']??'');
}

}