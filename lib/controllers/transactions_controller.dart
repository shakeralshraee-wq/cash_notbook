import 'package:get/get.dart';
import 'package:hive/hive.dart';
import '../models/transaction_model.dart';

class TransactionsController extends GetxController {
  var transactions = <TransactionModel>[].obs;
  late Box box;

  @override
  void onInit() {
    super.onInit();
    box = Hive.box('transactionsBox');
    loadTransactions();
  }

  void loadTransactions() {
    final data = box.get('transactions', defaultValue: []);
    transactions.value = (data as List)
        .map((e) => TransactionModel.fromMap(Map<String, dynamic>.from(e)))
        .toList();
  }

  void addTransaction(TransactionModel tx) {
    transactions.add(tx);
    saveToBox();
  }

  void deleteTransaction(int index) {
    transactions.removeAt(index);
    saveToBox();
  }

  void saveToBox() {
    box.put('transactions', transactions.map((e) => e.toMap()).toList());
  }
}
