import 'package:flutter/material.dart';

import '../home/home_screen.dart';

class PaymentSuccessScreen
    extends StatelessWidget {

  final String paymentType;

  final double total;

  final String currency;

  final String paymentMethod;

  const PaymentSuccessScreen({

    super.key,

    required this.paymentType,

    required this.total,

    required this.currency,

    required this.paymentMethod,
  });

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      body: Center(

        child: Padding(

          padding:
              const EdgeInsets.all(
            20,
          ),

          child: Column(

            mainAxisAlignment:
                MainAxisAlignment
                    .center,

            children: [

              // =====================
              // ICON
              // =====================

              const Icon(

                Icons.check_circle,

                size: 120,

                color: Colors.green,
              ),

              const SizedBox(
                height: 20,
              ),

              // =====================
              // TITLE
              // =====================

              const Text(

                "Pembayaran Berhasil",

                style: TextStyle(
                  fontSize: 28,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 30,
              ),

              // =====================
              // DETAIL
              // =====================

              Card(

                child: Padding(

                  padding:
                      const EdgeInsets.all(
                    20,
                  ),

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,

                    children: [

                      Text(
                        "Jenis: $paymentType",
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        "Total: Rp ${total.toStringAsFixed(0)}",
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        "Metode: $paymentMethod",
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        "Status: LUNAS",
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(
                height: 40,
              ),

              // =====================
              // BACK BUTTON
              // =====================

              SizedBox(

                width:
                    double.infinity,

                height: 50,

                child:
                    ElevatedButton(

                  onPressed: () {

                    Navigator.pushAndRemoveUntil(

                      context,

                      MaterialPageRoute(

                        builder:
                            (_) =>
                                const HomeScreen(),
                      ),

                      (route) => false,
                    );
                  },

                  child: const Text(
                    "Kembali ke Home",
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}