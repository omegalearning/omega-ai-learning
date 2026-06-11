class WalletRepository {
  WalletRepository._();

  static double _balance = 0;

  static double getBalance() {
    return _balance;
  }

  static void setBalance(double amount) {
    _balance = amount;
  }

  static void addAmount(double amount) {
    _balance += amount;
  }

  static bool withdraw(double amount) {
    if (_balance < amount) {
      return false;
    }

    _balance -= amount;

    return true;
  }

  static bool hasBalance(double amount) {
    return _balance >= amount;
  }
}