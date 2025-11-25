class bankAccount {
  double _balance = 0;

  void deposit(double amount) {
    _balance += amount;
  }

  double get currentbalance => _balance;
}
