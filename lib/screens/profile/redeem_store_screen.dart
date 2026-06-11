import 'package:flutter/material.dart';

class RedeemStoreScreen extends StatelessWidget {
  const RedeemStoreScreen({super.key});

  @override
  Widget build(BuildContext context) {

    final rewards = [

      ("🎁","Gift Card","500 Coins"),

      ("📚","Premium Course","1000 Coins"),

      ("🏆","Gold Badge","750 Coins"),

      ("🎓","Certificate","300 Coins"),

    ];

    return Scaffold(

      backgroundColor: const Color(0xffF8FAFC),

      appBar: AppBar(

        title: const Text("Redeem Store"),

        backgroundColor: Colors.white,

      ),

      body: ListView.builder(

        padding: const EdgeInsets.all(20),

        itemCount: rewards.length,

        itemBuilder: (context,index){

          final item = rewards[index];

          return Card(

            child: ListTile(

              leading: Text(

                item.$1,

                style: const TextStyle(fontSize:30),

              ),

              title: Text(item.$2),

              subtitle: Text(item.$3),

              trailing: ElevatedButton(

                onPressed: () {},

                child: const Text("Redeem"),

              ),

            ),

          );

        },

      ),

    );

  }

}