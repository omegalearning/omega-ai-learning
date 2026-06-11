import 'package:flutter/material.dart';

import 'change_password_screen.dart';

class AccountScreen extends StatelessWidget {
  const AccountScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const omkiId = "SKLA7K9X2P8";

    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),
      appBar: AppBar(
        title: const Text("Account Information"),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xff5B4CF0),
                    Color(0xff7C3AED),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Column(
                children: [
                  Icon(
                    Icons.verified_user,
                    color: Colors.white,
                    size: 60,
                  ),
                  SizedBox(height: 12),
                  Text(
                    "Account Overview",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    "Secure & Verified Profile",
                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 24),

            _infoCard(
              icon: Icons.badge,
              title: "OMKI ID",
              value: omkiId,
            ),

            _infoCard(
              icon: Icons.groups,
              title: "Affiliate ID",
              value: omkiId,
            ),

            _infoCard(
              icon: Icons.email,
              title: "Registered Email",
              value: "user@OMKI.com",
            ),

            _infoCard(
              icon: Icons.phone,
              title: "Mobile Number",
              value: "+91 9876543210",
            ),

            _infoCard(
              icon: Icons.verified,
              title: "Email Verification",
              value: "Verified",
            ),

            _infoCard(
              icon: Icons.workspace_premium,
              title: "Account Type",
              value: "Premium Student",
            ),

            _infoCard(
              icon: Icons.calendar_month,
              title: "Account Created",
              value: "08 June 2026",
            ),

            _infoCard(
              icon: Icons.security,
              title: "Device Security",
              value: "Protected",
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.lock_reset),
                label: const Text(
                  "Change Password",
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) =>
                          const ChangePasswordScreen(),
                    ),
                  );
                },
              ),
            ),

            const SizedBox(height: 12),

            SizedBox(
              width: double.infinity,
              height: 55,
              child: OutlinedButton.icon(
                icon: const Icon(Icons.security),
                label: const Text(
                  "Manage Security",
                ),
                onPressed: () {
                  ScaffoldMessenger.of(context)
                      .showSnackBar(
                    const SnackBar(
                      content: Text(
                        "Security Center Coming Soon",
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _infoCard({
    required IconData icon,
    required String title,
    required String value,
  }) {
    return Card(
      elevation: 0,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(18),
      ),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: const Color(0xffEEE8FF),
          child: Icon(
            icon,
            color: Colors.deepPurple,
          ),
        ),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(value),
      ),
    );
  }
}