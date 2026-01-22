class TransactionModel {
  String type;
  double amount;
  String category;
  String date;

  TransactionModel({
    required this.type,
    required this.amount,
    required this.category,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'type': type,
      'amount': amount,
      'category': category,
      'date': date,
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      type: map['type'],
      amount: map['amount'],
      category: map['category'],
      date: map['date'],
    );
  }
}
