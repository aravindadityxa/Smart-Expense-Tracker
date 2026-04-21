import 'package:flutter/foundation.dart';
import 'package:smart_expense_tracker/models/expense.dart';
import 'package:smart_expense_tracker/services/storage_service.dart';
import 'package:uuid/uuid.dart';

/// Provider for managing expenses
class ExpenseProvider extends ChangeNotifier {
  List<Expense> _expenses = [];
  DateTime? _selectedDate;

  List<Expense> get expenses => _expenses;
  DateTime? get selectedDate => _selectedDate;

  /// Get filtered expenses by date
  List<Expense> get filteredExpenses {
    if (_selectedDate == null) return _expenses;
    return _expenses
        .where((e) =>
            e.date.year == _selectedDate!.year &&
            e.date.month == _selectedDate!.month &&
            e.date.day == _selectedDate!.day)
        .toList();
  }

  /// Get today's expenses
  List<Expense> get todayExpenses {
    final today = DateTime.now();
    return _expenses
        .where((e) =>
            e.date.year == today.year &&
            e.date.month == today.month &&
            e.date.day == today.day)
        .toList();
  }

  /// Get total amount
  double get totalAmount => _expenses.fold(0, (sum, e) => sum + e.amount);

  /// Get today's total
  double get todayTotal =>
      todayExpenses.fold(0, (sum, e) => sum + e.amount);

  /// Get expenses by category
  Map<ExpenseCategory, double> get categoryTotals {
    final Map<ExpenseCategory, double> totals = {};
    for (var category in ExpenseCategory.values) {
      totals[category] = _expenses
          .where((e) => e.category == category)
          .fold(0, (sum, e) => sum + e.amount);
    }
    return totals;
  }

  /// Initialize provider - load expenses from storage
  Future<void> initialize() async {
    _expenses = await StorageService.getExpenses();
    _expenses.sort((a, b) => b.date.compareTo(a.date));
    notifyListeners();
  }

  /// Add new expense
  Future<void> addExpense({
    required String title,
    required double amount,
    required ExpenseCategory category,
    required DateTime date,
    String? notes,
  }) async {
    const uuid = Uuid();
    final expense = Expense(
      id: uuid.v4(),
      title: title,
      amount: amount,
      category: category,
      date: date,
      notes: notes,
    );

    _expenses.insert(0, expense);
    _expenses.sort((a, b) => b.date.compareTo(a.date));
    await StorageService.saveExpenses(_expenses);
    notifyListeners();
  }

  /// Delete expense
  Future<void> deleteExpense(String id) async {
    _expenses.removeWhere((e) => e.id == id);
    await StorageService.saveExpenses(_expenses);
    notifyListeners();
  }

  /// Set selected date
  void setSelectedDate(DateTime? date) {
    _selectedDate = date;
    notifyListeners();
  }

  /// Clear selected date
  void clearFilter() {
    _selectedDate = null;
    notifyListeners();
  }

  /// Delete all expenses
  Future<void> deleteAllExpenses() async {
    _expenses.clear();
    await StorageService.clearExpenses();
    notifyListeners();
  }

  /// Get expenses for date range
  List<Expense> getExpensesByDateRange(DateTime start, DateTime end) {
    return _expenses.where((e) {
      return e.date.isAfter(start) && e.date.isBefore(end.add(Duration(days: 1)));
    }).toList();
  }
}
