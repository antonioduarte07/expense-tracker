import 'package:hive/hive.dart';

part 'expense.g.dart';

@HiveType(typeId: 0)
class Expense extends HiveObject {
  @HiveField(0)
  String id;

  @HiveField(1)
  String title;

  @HiveField(2)
  String description;

  @HiveField(3)
  double amount;

  @HiveField(4)
  String category;

  @HiveField(5)
  DateTime date;

  Expense({
    required this.id,
    required this.title,
    required this.description,
    required this.amount,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'amount': amount,
      'category': category,
      'date': date.toIso8601String(),
    };
  }

  factory Expense.fromJson(Map<String, dynamic> json) {
    return Expense(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      amount: json['amount'].toDouble(),
      category: json['category'],
      date: DateTime.parse(json['date']),
    );
  }
}

// Categorias pré-definidas
class ExpenseCategory {
  static const String food = 'Alimentação';
  static const String transport = 'Transporte';
  static const String entertainment = 'Lazer';
  static const String shopping = 'Compras';
  static const String bills = 'Contas';
  static const String health = 'Saúde';
  static const String education = 'Educação';
  static const String other = 'Outros';

  static List<String> getAll() {
    return [
      food,
      transport,
      entertainment,
      shopping,
      bills,
      health,
      education,
      other,
    ];
  }

  static IconData getIcon(String category) {
    switch (category) {
      case food:
        return Icons.restaurant;
      case transport:
        return Icons.directions_car;
      case entertainment:
        return Icons.movie;
      case shopping:
        return Icons.shopping_bag;
      case bills:
        return Icons.receipt;
      case health:
        return Icons.medical_services;
      case education:
        return Icons.school;
      default:
        return Icons.category;
    }
  }

  static Color getColor(String category) {
    switch (category) {
      case food:
        return Colors.orange;
      case transport:
        return Colors.blue;
      case entertainment:
        return Colors.purple;
      case shopping:
        return Colors.pink;
      case bills:
        return Colors.red;
      case health:
        return Colors.green;
      case education:
        return Colors.teal;
      default:
        return Colors.grey;
    }
  }
}

