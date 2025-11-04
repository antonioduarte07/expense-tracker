import 'package:flutter/foundation.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../models/expense.dart';

class ExpenseProvider extends ChangeNotifier {
  final Box<Expense> _box = Hive.box<Expense>('expenses');
  
  List<Expense> get expenses => _box.values.toList();
  
  double get totalAmount {
    return expenses.fold(0.0, (sum, expense) => sum + expense.amount);
  }
  
  double getMonthlyTotal(DateTime month) {
    return expenses
        .where((expense) =>
            expense.date.year == month.year &&
            expense.date.month == month.month)
        .fold(0.0, (sum, expense) => sum + expense.amount);
  }
  
  Map<String, double> getCategoryTotals() {
    Map<String, double> totals = {};
    for (var expense in expenses) {
      totals[expense.category] =
          (totals[expense.category] ?? 0) + expense.amount;
    }
    return totals;
  }
  
  List<Expense> getExpensesByCategory(String category) {
    return expenses.where((expense) => expense.category == category).toList();
  }
  
  List<Expense> getRecentExpenses({int limit = 5}) {
    final sorted = List<Expense>.from(expenses);
    sorted.sort((a, b) => b.date.compareTo(a.date));
    return sorted.take(limit).toList();
  }
  
  Future<void> addExpense(Expense expense) async {
    await _box.put(expense.id, expense);
    notifyListeners();
  }
  
  Future<void> updateExpense(Expense expense) async {
    await _box.put(expense.id, expense);
    notifyListeners();
  }
  
  Future<void> deleteExpense(String id) async {
    await _box.delete(id);
    notifyListeners();
  }
  
  Expense? getExpenseById(String id) {
    return _box.get(id);
  }
}

