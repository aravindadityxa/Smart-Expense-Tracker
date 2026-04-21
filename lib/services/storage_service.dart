import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:smart_expense_tracker/models/expense.dart';

/// Service for managing local storage using SharedPreferences
class StorageService {
  static const String _expenseKey = 'expenses';
  static late SharedPreferences _prefs;

  /// Initialize SharedPreferences
  static Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  /// Save all expenses
  static Future<void> saveExpenses(List<Expense> expenses) async {
    try {
      final jsonList = expenses.map((e) => jsonEncode(e.toJson())).toList();
      await _prefs.setStringList(_expenseKey, jsonList);
    } catch (e) {
      print('Error saving expenses: $e');
    }
  }

  /// Get all expenses
  static Future<List<Expense>> getExpenses() async {
    try {
      final jsonList = _prefs.getStringList(_expenseKey) ?? [];
      return jsonList
          .map((json) => Expense.fromJson(jsonDecode(json)))
          .toList();
    } catch (e) {
      print('Error getting expenses: $e');
      return [];
    }
  }

  /// Clear all expenses
  static Future<void> clearExpenses() async {
    try {
      await _prefs.remove(_expenseKey);
    } catch (e) {
      print('Error clearing expenses: $e');
    }
  }

  /// Delete single expense
  static Future<void> deleteExpense(String id) async {
    try {
      final expenses = await getExpenses();
      expenses.removeWhere((e) => e.id == id);
      await saveExpenses(expenses);
    } catch (e) {
      print('Error deleting expense: $e');
    }
  }
}
