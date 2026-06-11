import 'package:flutter/material.dart';

class AffiliateScreen extends StatelessWidget {
  const AffiliateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          "Learn & Earn",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [

          Container(
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(24),
              gradient: const LinearGradient(
                colors: [
                  Color(0xff4F46E5),
                  Color(0xff7C3AED),
                ],
              ),
            ),
            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  "Total Earnings",
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 16,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "₹ 0",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  "Start sharing courses and earn unlimited income.",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),

              ],
            ),
          ),

          const SizedBox(height: 28),

          Row(
            children: [

              Expanded(
                child: _smallCard(
                  "Team",
                  "0",
                  Icons.groups,
                  Colors.blue,
                ),
              ),

              const SizedBox(width: 16),

              Expanded(
                child: _smallCard(
                  "Rank",
                  "Starter",
                  Icons.workspace_premium,
                  Colors.orange,
                ),
              ),

            ],
          ),

          const SizedBox(height: 24),

          _menu(
            "Referral Link",
            Icons.link,
          ),

          _menu(
            "Income History",
            Icons.history,
          ),

          _menu(
            "Wallet",
            Icons.account_balance_wallet,
          ),

          _menu(
            "Withdraw",
            Icons.payments,
          ),

          _menu(
            "Rewards",
            Icons.card_giftcard,
          ),

          _menu(
            "Leaderboard",
            Icons.emoji_events,
          ),

          _menu(
            "Marketing Tools",
            Icons.campaign,
          ),

          _menu(
            "KYC Verification",
            Icons.verified_user,
          ),

          const SizedBox(height: 30),

          ElevatedButton(
            style: ElevatedButton.styleFrom(
              minimumSize: const Size(
                double.infinity,
                56,
              ),
              backgroundColor: Colors.deepPurple,
              shape: RoundedRectangleBorder(
                borderRadius:
                    BorderRadius.circular(16),
              ),
            ),
            onPressed: () {},
            child: const Text(
              "Invite Friends",
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
              ),
            ),
          ),

          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _smallCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [

          CircleAvatar(
            backgroundColor:
                color.withValues(alpha:.12),
            child: Icon(
              icon,
              color: color,
            ),
          ),

          const SizedBox(height: 12),

          Text(
            value,
            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 6),

          Text(title),

        ],
      ),
    );
  }

  Widget _menu(
    String title,
    IconData icon,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: Colors.deepPurple,
        ),
        title: Text(title),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
      ),
    );
  }
}