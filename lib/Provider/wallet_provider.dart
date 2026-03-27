import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class WalletProvider with ChangeNotifier {
  int _balance = 0;
  static const String _balanceKey = 'user_rbx_balance';

  int get balance => _balance;

  WalletProvider() {
    _loadBalance();
  }

  Future<void> _loadBalance() async {
    final prefs = await SharedPreferences.getInstance();
    _balance = prefs.getInt(_balanceKey) ?? 0;
    notifyListeners();
  }

  Future<void> addBalance(int amount) async {
    _balance += amount;
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt(_balanceKey, _balance);
    notifyListeners();
  }

  Future<void> resetBalance() async {
    _balance = 0;
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_balanceKey);
    notifyListeners();
  }
}
