import 'package:budget_manager/core/constants/app_colors.dart';
import 'package:budget_manager/core/constants/app_style.dart';
import 'package:budget_manager/core/utils/app_utils.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class ExpensesListView extends StatelessWidget {
  const ExpensesListView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Expenses'),
        backgroundColor: AppColors.primaryColor,
        centerTitle: true,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection('expenses').snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final expenses = snapshot.data?.docs ?? [];
          if (expenses.isEmpty) {
            return Center(
              child: Text('No Expenses Added', style: AppStyle.heading3),
            );
          }

          return ListView.separated(
            separatorBuilder: (_, __) => const Divider(),
            itemCount: expenses.length,
            itemBuilder: (context, index) {
              final data = expenses[index].data() as Map<String, dynamic>;
              final title = data['title'] ?? "No Title";
              final amount = (data['amount'] as num).toDouble();
              final timestamp = data['date'];
              final DateTime? date =
                  timestamp != null && timestamp is Timestamp
                      ? timestamp.toDate()
                      : null;

              return ListTile(
                leading: const Icon(Icons.money, color: Colors.green),
                title: Text(title, style: AppStyle.heading3),
                subtitle: Text(
                  date != null ? AppUtils.formatDate(date) : "No Date",
                  style: const TextStyle(fontSize: 12),
                ),
                trailing: Text(
                  "Rs. ${AppUtils.formatCurrency(amount)}",
                  style: AppStyle.heading3
                      .copyWith(color: AppColors.primaryColor),
                ),
              );
            },
          );
        },
      ),
    );
  }
}