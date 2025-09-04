import 'package:flutter/material.dart';
import 'package:budget_manager/core/constants/app_colors.dart';
import 'package:budget_manager/core/constants/app_strings.dart';
import 'package:budget_manager/core/constants/app_style.dart';
import 'package:cloud_firestore/cloud_firestore.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(AppStrings.dashboardTitle),
        backgroundColor: AppColors.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// 🔹 Total Budget
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('budgets').snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final budgets = snapshot.data!.docs;
                final totalBudget = budgets.fold<double>(
                  0.0,
                  (sum, doc) => sum + (doc['amount'] as num).toDouble(),
                );

                return Card(
                  color: AppColors.primaryColor.withOpacity(0.1),
                  child: ListTile(
                    title: const Text("Total Budget", style: AppStyle.heading2),
                    trailing: Text(
                      "Rs. $totalBudget",
                      style: AppStyle.heading3,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 16),

            /// 🔹 Total Expenses
            StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('expenses').snapshots(),
              builder: (context, snapshot) {
                if (!snapshot.hasData) {
                  return const Center(child: CircularProgressIndicator());
                }
                final expenses = snapshot.data!.docs;
                final totalExpenses = expenses.fold<double>(
                  0.0,
                  (sum, doc) => sum + (doc['amount'] as num).toDouble(),
                );

                return Card(
                  color: AppColors.errorColor.withOpacity(0.1),
                  child: ListTile(
                    title: const Text("Total Expenses", style: AppStyle.heading2),
                    trailing: Text(
                      "Rs. $totalExpenses",
                      style: AppStyle.heading3.copyWith(color: AppColors.errorColor),
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
