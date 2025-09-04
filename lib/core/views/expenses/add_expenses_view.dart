import 'package:budget_manager/core/constants/app_colors.dart';
import 'package:budget_manager/core/constants/app_style.dart';
import 'package:budget_manager/core/utils/app_utils.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class AddExpenseView extends StatefulWidget {
  const AddExpenseView({super.key});

  @override
  State<AddExpenseView> createState() => _AddExpenseViewState();
}

class _AddExpenseViewState extends State<AddExpenseView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _titleController = TextEditingController();
  final TextEditingController _amountController = TextEditingController();
  String? _selectedCategory;

  final List<String> categories = [
    "Food",
    "Travel",
    "Shopping",
    "Entertainment",
    "Health",
    "Salary",
    "Other"
  ];

  Future<void> saveExpense() async {
    if (_formKey.currentState!.validate() && _selectedCategory != null) {
      final expense = {
        "id": const Uuid().v4(),
        "title": _titleController.text.trim(),
        "amount": double.parse(_amountController.text),
        "category": _selectedCategory, // ✅ Important for progress bars
        "createdAt": DateTime.now(),
      };

      await FirebaseFirestore.instance.collection("expenses").add(expense);

      AppUtils.showSnackBar(
        context,
        "Expense Added Successfully",
        backgroundColor: AppColors.primaryColor,
      );
      _titleController.clear();
      _amountController.clear();
      Navigator.pop(context); // go back to dashboard
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Expense"),
        backgroundColor: AppColors.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _titleController,
                decoration: InputDecoration(
                  labelText: 'Expense Title',
                  labelStyle: AppStyle.labelTextStyle,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter Title' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _amountController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: 'Amount',
                  labelStyle: AppStyle.labelTextStyle,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                validator: (value) =>
                    value == null || value.isEmpty ? 'Enter Amount' : null,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                items: categories
                    .map((cat) => DropdownMenuItem(
                          value: cat,
                          child: Text(cat),
                        ))
                    .toList(),
                decoration: InputDecoration(
                  labelText: 'Category',
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onChanged: (value) => setState(() {
                  _selectedCategory = value;
                }),
                validator: (value) =>
                    value == null ? 'Please select category' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveExpense,
                child: const Text('Save Expense'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
