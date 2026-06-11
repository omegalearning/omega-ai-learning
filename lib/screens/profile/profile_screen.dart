import 'package:flutter/material.dart';

import 'account_screen.dart';
import 'affiliate_screen.dart';
import 'edit_profile_screen.dart';
import 'kyc_screen.dart';
import 'learning_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          "My Profile",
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
            padding: const EdgeInsets.all(20),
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
              children: [

                CircleAvatar(
                  radius: 42,
                  backgroundColor: Colors.white,
                  child: Icon(
                    Icons.person,
                    size: 48,
                    color: Colors.deepPurple,
                  ),
                ),

                SizedBox(height: 16),

                Text(
                  "Welcome Learner",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 24,
                  ),
                ),

                SizedBox(height: 6),

                Text(
                  "Keep Learning Every Day 🚀",
                  style: TextStyle(
                    color: Colors.white70,
                  ),
                ),

              ],
            ),
          ),

          const SizedBox(height: 30),

          _tile(
            context,
            "My Learning",
            Icons.play_circle_fill,
            Colors.orange,
            const LearningScreen(),
          ),

          _tile(
            context,
            "Affiliate Dashboard",
            Icons.groups,
            Colors.green,
            const AffiliateScreen(),
          ),

          _tile(
            context,
            "Edit Profile",
            Icons.edit,
            Colors.blue,
            const EditProfileScreen(),
          ),

          _tile(
            context,
            "Account",
            Icons.person_outline,
            Colors.deepPurple,
            const AccountScreen(),
          ),

          _tile(
            context,
            "KYC Verification",
            Icons.verified_user,
            Colors.red,
            const KycScreen(),
          ),

          Container(
            margin: const EdgeInsets.only(top: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              leading: const Icon(Icons.settings),
              title: const Text("Settings"),
              trailing: const Icon(Icons.arrow_forward_ios,size:16),
            ),
          ),

          Container(
            margin: const EdgeInsets.only(top: 16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
            ),
            child: ListTile(
              leading: const Icon(
                Icons.logout,
                color: Colors.red,
              ),
              title: const Text(
                "Logout",
              ),
              trailing: const Icon(Icons.arrow_forward_ios,size:16),
            ),
          ),

          const SizedBox(height: 30),

        ],
      ),
    );
  }

  Widget _tile(
    BuildContext context,
    String title,
    IconData icon,
    Color color,
    Widget page,
  ) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: color.withValues(alpha:.12),
          child: Icon(
            icon,
            color: color,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 16,
        ),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => page,
            ),
          );
        },
      ),
    );
  }
}