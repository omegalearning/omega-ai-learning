import 'package:flutter/material.dart';

class WalletScreen extends StatelessWidget {
  const WalletScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(
        title: const Text("Wallet"),
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),

        child: Column(

          children: [

            Container(

              width: double.infinity,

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

                children: [

                  Text(

                    "Available Balance",

                    style: TextStyle(

                      color: Colors.white70,

                    ),

                  ),

                  SizedBox(height: 10),

                  Text(

                    "₹0",

                    style: TextStyle(

                      color: Colors.white,

                      fontSize: 36,

                      fontWeight: FontWeight.bold,

                    ),

                  ),

                ],

              ),

            ),

            const SizedBox(height: 30),

            ListTile(

              leading: const Icon(Icons.add_card),

              title: const Text("Add Money"),

              trailing: const Icon(Icons.arrow_forward_ios,size:16),

            ),

            ListTile(

              leading: const Icon(Icons.history),

              title: const Text("Transaction History"),

              trailing: const Icon(Icons.arrow_forward_ios,size:16),

            ),

            ListTile(

              leading: const Icon(Icons.payments),

              title: const Text("Withdraw"),

              trailing: const Icon(Icons.arrow_forward_ios,size:16),

            ),

          ],

        ),

      ),

    );

  }

}