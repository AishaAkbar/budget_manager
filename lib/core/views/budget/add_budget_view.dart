import 'package:budget_manager/core/constants/app_colors.dart';
import 'package:budget_manager/core/constants/app_strings.dart';
import 'package:budget_manager/core/constants/app_style.dart';
import 'package:budget_manager/core/models/budget_model.dart';
import 'package:budget_manager/core/services/budget_services.dart';
import 'package:budget_manager/core/utils/app_utils.dart';
import 'package:flutter/material.dart';
import 'package:uuid/uuid.dart';

class AddBudgetView extends StatefulWidget {
  const AddBudgetView({super.key});

  @override
  State<AddBudgetView> createState() => _AddBudgetViewState();
}

class _AddBudgetViewState extends State<AddBudgetView> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _amountController = TextEditingController();
  final BudgetServices _budgetServices = BudgetServices();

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

  Future<void> saveBudget() async {
    if (_formKey.currentState!.validate() && _selectedCategory != null) {
      final budget = Budget(
        id: const Uuid().v4(),
        title: _selectedCategory!, // ✅ use selected category
        amount: double.parse(_amountController.text),
        createdAt: DateTime.now(),
      );

      await _budgetServices.addBudget(budget);

      AppUtils.showSnackBar(
        context,
        AppStrings.budgetAddedSuccess,
        backgroundColor: AppColors.primaryColor,
      );
      _amountController.clear();
      _selectedCategory = null;
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.addBudgetTitle),
        backgroundColor: AppColors.primaryColor,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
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
                    value == null || value.isEmpty ? 'Enter Limit' : null,
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: saveBudget,
                child: const Text('Save Budget'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
