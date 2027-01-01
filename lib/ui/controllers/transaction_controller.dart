import 'dart:convert';
import 'dart:io';
import 'dart:typed_data';

import 'package:file_picker/file_picker.dart';
import 'package:get/get.dart';
import 'package:loggy/loggy.dart';

import '../../../domain/entities/transaction.dart';
import '../../../domain/repositories/i_transaction_repository.dart';

class TransactionController extends GetxController {
  final ITransactionRepository _transactionUseCase;
  List<Transaction> currentUserTransactions = [];

  TransactionController({required this._transactionUseCase});

  Future<List<Transaction>?> getUserTransactions({
    required String userEmail,
  }) async {
    List<Transaction>? userTransactions = await _transactionUseCase
        .getUserTransactions(userEmail: userEmail);
    logInfo('Got ${userTransactions?.length} transactions for the user');
    currentUserTransactions = userTransactions ?? [];
    return userTransactions;
  }

  double getMonthTotal({int month = 1}) {
    return currentUserTransactions
        .where((trans) => trans.dateTime.month == month)
        .fold(0, (total, transaction) => total += transaction.value);
  }

  double getMonthExpenses({int month = 1}) {
    return currentUserTransactions
        .where((trans) => trans.dateTime.month == month && trans.value < 0)
        .fold(0, (total, transaction) => total += transaction.value);
  }

  List<MapEntry<DateTime, List<Transaction>>> groupTransactionsByDate() {
    Map<DateTime, List<Transaction>> grouped = {};

    for (Transaction trans in currentUserTransactions) {
      DateTime key = DateTime(
        trans.dateTime.year,
        trans.dateTime.month,
        trans.dateTime.day,
      );
      grouped.putIfAbsent(key, () => []);
      grouped[key]!.add(trans);
    }

    return grouped.entries.toList();
  }

  Future<void> addTransaction({required Transaction transaction}) async {
    await _transactionUseCase.addTransaction(transaction: transaction);
    logInfo(
      'Added transaction for ${transaction.userEmail}, with date: ${transaction.dateTime}',
    );
  }

  Future<bool> updateTransaction({required Transaction transaction}) async {
    try {
      await _transactionUseCase.updateTransaction(transaction: transaction);
      logInfo('Updated transaction with for ${transaction.userEmail}');
      return true;
    } catch (e) {
      logError('Error updating the transaction. ${e.toString()}');
      return false;
    }
  }

  Future<bool> deleteTransaction({required Transaction transaction}) async {
    try {
      await _transactionUseCase.deleteTransaction(transaction: transaction);
      logInfo(
        'Deleted transaction with for ${transaction.userEmail}, with date: ${transaction.dateTime}',
      );
      return true;
    } catch (e) {
      logError('Error deleting the transaction. ${e.toString()}');
      return false;
    }
  }

  Future<void> deleteAllUserTransactions({required String userEmail}) async {
    await _transactionUseCase.deleteAllUserTransactions(userEmail: userEmail);
    logInfo('Emptied transaction list for $userEmail');
  }

  Future<Uint8List> exportUserTransactions({required String userEmail}) async {
    List<Transaction>? transList = await getUserTransactions(
      userEmail: userEmail,
    );
    BytesBuilder bytesBuilder = BytesBuilder();
    if (transList != null) {
      for (Transaction element in transList) {
        bytesBuilder.add(utf8.encode("${element.exportBasic()}\n"));
      }
    }
    return bytesBuilder.toBytes();
  }

  Future<void> importUserTransactions({
    required String userEmail,
    required PlatformFile platformFile,
  }) async {
    Uint8List encoded = await platformFile.readAsBytes();
    List<String> transData = utf8.decode(encoded).split("\n");
    transData.removeLast();
    for (String element in transData) {
      List splitData = element.split(",");
      logInfo(element);
      addTransaction(
        transaction: Transaction(
          userEmail: userEmail,
          dateTime: DateTime.parse(splitData[0]),
          label: splitData[1],
          value: double.parse(splitData[2]),
          category: splitData[3],
        ),
      );
    }
  }

  void logOut() {
    currentUserTransactions.clear();
  }
}
