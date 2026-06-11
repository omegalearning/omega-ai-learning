class AffiliateDashboardModel {
  final double totalEarnings;
  final double walletBalance;
  final int totalReferrals;
  final int activeTeam;
  final String rank;
  final double monthlyIncome;
  final double withdrawableAmount;

  const AffiliateDashboardModel({
    required this.totalEarnings,
    required this.walletBalance,
    required this.totalReferrals,
    required this.activeTeam,
    required this.rank,
    required this.monthlyIncome,
    required this.withdrawableAmount,
  });
}