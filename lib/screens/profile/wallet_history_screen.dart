import 'package:flutter/material.dart';

class WalletHistoryScreen extends StatelessWidget {
  const WalletHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(

        title: const Text("Wallet History"),

        backgroundColor: Colors.white,

      ),

      body: ListView.builder(

        padding: const EdgeInsets.all(20),

        itemCount: 10,

        itemBuilder: (context,index){

          return Card(

            child: ListTile(

              leading: const Icon(
                Icons.account_balance_wallet,
                color: Colors.green,
              ),

              title: Text(
                "Reward #${index+1}",
              ),

              subtitle: const Text(
                "Coins Added",
              ),

              trailing: Text(
                "+${(index+1)*10}",
              ),

            ),

          );

        },

      ),

    );

  }

}