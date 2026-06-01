import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

class PaymentHistoryScreen
    extends StatelessWidget {

  const PaymentHistoryScreen({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {

    final box =
        Hive.box(
      "payments",
    );

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Riwayat Pembayaran",
        ),
      ),

      body:
          ValueListenableBuilder(

        valueListenable:
            box.listenable(),

        builder:
            (
              context,
              Box box,
              _,
            ) {

          if (box.isEmpty) {

            return const Center(
              child: Text(
                "Belum ada pembayaran",
              ),
            );
          }

          return ListView.builder(

            itemCount:
                box.length,

            itemBuilder:
                (
                  context,
                  index,
                ) {

              final item =
                  box.getAt(
                index,
              );

              return Card(

                margin:
                    const EdgeInsets.symmetric(

                  horizontal: 16,

                  vertical: 8,
                ),

                child:
                    ListTile(

                  leading:
                      const Icon(
                    Icons.payment,
                  ),

                  title: Text(
                    item["type"],
                  ),

                  subtitle:
                      Column(

                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(
                        "Rp ${item["amount"]}",
                      ),

                      Text(
                        item["method"],
                      ),

                      Text(
                        item["status"],
                      ),

                      Text(
                        item["createdAt"],
                        style: const TextStyle(
                          fontSize: 11,
                        ),
                      ),
                      
                    ],
                  ),

                  trailing:
                      const Icon(
                    Icons.check_circle,
                    color:
                        Colors.green,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}