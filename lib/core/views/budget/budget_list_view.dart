import 'package:budget_manager/core/constants/app_colors.dart';
import 'package:budget_manager/core/constants/app_style.dart';
import 'package:budget_manager/core/utils/app_utils.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

class BudgetListView extends StatelessWidget {
  const BudgetListView({super.key});

  // 🎨 Category colors
  Color _getCategoryColor(String category) {
    switch (category.toLowerCase()) {
      case "food":
        return Colors.green;
      case "travel":
        return Colors.blue;
      case "shopping":
        return Colors.orange;
      case "entertainment":
        return Colors.purple;
      case "health":
        return Colors.red;
      case "salary":
        return Colors.teal;
      default:
        return AppColors.primaryColor; // fallback
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Budget Progress"),
        centerTitle: true,
        backgroundColor: AppColors.primaryColor,
      ),
      body: StreamBuilder<QuerySnapshot>(
        stream: FirebaseFirestore.instance.collection("budgets").snapshots(),
        builder: (context, budgetSnapshot) {
          if (budgetSnapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final budgets = <String, double>{};
          if (budgetSnapshot.hasData) {
            for (var doc in budgetSnapshot.data!.docs) {
              final data = doc.data() as Map<String, dynamic>;
              final category = data["title"] ?? "Other";
              final amount = (data["amount"] as num).toDouble();
              budgets[category] = amount;
            }
          }

          return StreamBuilder<QuerySnapshot>(
            stream:
                FirebaseFirestore.instance.collection("expenses").snapshots(),
            builder: (context, expenseSnapshot) {
              if (expenseSnapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final expenses = expenseSnapshot.data?.docs ?? [];

              // ✅ Group expenses by category
              final categoryTotals = <String, double>{};
              for (var doc in expenses) {
                final data = doc.data() as Map<String, dynamic>;
                final category = data["category"] ?? "Other";
                final amount = (data["amount"] as num).toDouble();
                categoryTotals[category] =
                    (categoryTotals[category] ?? 0) + amount;
              }

              // ✅ Merge budgets + expenses categories
              final allCategories = {
                ...budgets.keys,
                ...categoryTotals.keys,
              };

              return ListView(
                padding: const EdgeInsets.all(16),
                children: allCategories.map((category) {
                  final totalBudget = budgets[category] ?? 0.0;
                  final spent = categoryTotals[category] ?? 0.0;
                  final percent =
                      totalBudget > 0 ? (spent / totalBudget).clamp(0.0, 1.0) : 1.0;
                  final remaining =
                      totalBudget > 0 ? (totalBudget - spent) : 0.0;

                  return Card(
                    margin: const EdgeInsets.only(bottom: 16),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12)),
                    elevation: 3,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(category, style: AppStyle.heading2),
                          const SizedBox(height: 10),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: percent,
                              minHeight: 14,
                              color: _getCategoryColor(category),
                              backgroundColor: Colors.grey.shade300,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            totalBudget > 0
                                ? "Spent: Rs. ${AppUtils.formatCurrency(spent)}\n"
                                  "Remaining: Rs. ${AppUtils.formatCurrency(remaining)}"
                                : "Spent: Rs. ${AppUtils.formatCurrency(spent)}\n"
                                  "No budget set",
                            style: const TextStyle(fontSize: 14),
                          )
                        ],
                      ),
                    ),
                  );
                }).toList(),
              );
            },
          );
        },
      ),
    );
  }
}
