import 'package:intl/intl.dart';

/// Enum for expense categories
enum ExpenseCategory {
  food('🍔 Food'),
  transport('🚗 Transport'),
  shopping('🛍️ Shopping'),
  entertainment('🎬 Entertainment'),
  bills('📝 Bills'),
  health('⚕️ Health'),
  other('📌 Other');

  const ExpenseCategory(this.label);
  final String label;

  /// Get category icon
  String get icon => label.split(' ').first;

  /// Get category name
  String get categoryName => label.split(' ').last;
}

/// Expense Model
class Expense {
  final String id;
  final String title;
  final double amount;
  final ExpenseCategory category;
  final DateTime date;
  final String? notes;

  Expense({
    required this.id,
    required this.title,
    required this.amount,
    required this.category,
    required this.date,
    this.notes,
  });

  /// Convert to JSON for storage
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'amount': amount,
      'category': category.index,
      'date': date.toIso8601String(),
      'notes': notes,
    };
  }

  /// Create from JSON
  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'] as String,
      title: json['title'] as String,
      amount: (json['amount'] as num).toDouble(),
      category: ExpenseCategory.values[json['category'] as int],
      date: DateTime.parse(json['date'] as String),
      notes: json['notes'] as String?,
    );
  }

  /// Format amount as currency
  String get formattedAmount => '\$${amount.toStringAsFixed(2)}';

  /// Format date
  String get formattedDate => DateFormat('MMM dd, yyyy').format(date);

  /// Format time
  String get formattedTime => DateFormat('hh:mm a').format(date);
}
