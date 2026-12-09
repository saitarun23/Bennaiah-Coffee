import 'package:flutter/foundation.dart';

class WalletController extends ChangeNotifier {
  WalletController._();
  static final WalletController instance = WalletController._();

  double _balance = 250; // starting dummy balance
  double get balance => _balance;

  void add(double amount) {
    _balance += amount;
    notifyListeners();
  }
}