import 'package:flutter/material.dart';

import 'payment_success_screen.dart';

class PaymentDetailScreen
    extends StatefulWidget {

  final String paymentType;

  final double total;

  final double converted;

  final String currency;

  const PaymentDetailScreen({

    super.key,

    required this.paymentType,

    required this.total,

    required this.converted,

    required this.currency,
  });

  @override
  State<PaymentDetailScreen>
      createState() =>
          _PaymentDetailScreenState();
}

class _PaymentDetailScreenState
    extends State<PaymentDetailScreen> {

  String paymentMethod =
      "Bank Transfer";

  bool isLoading = false;

  // =========================
  // PAY
  // =========================

  Future handlePayment()
      async {

    setState(() {
      isLoading = true;
    });

    // SIMULASI LOADING
    await Future.delayed(
      const Duration(
        seconds: 2,
      ),
    );

    if (!mounted) return;

    Navigator.pushReplacement(

      context,

      MaterialPageRoute(

        builder:
            (_) =>
                PaymentSuccessScreen(

          paymentType:
              widget.paymentType,

          total:
              widget.total,

          currency:
              widget.currency,

          paymentMethod:
              paymentMethod,
        ),
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Rincian Pembayaran",
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(
          20,
        ),

        child: ListView(

          children: [

            // =====================
            // INVOICE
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

                    const Text(

                      "Invoice",

                      style: TextStyle(
                        fontSize: 24,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Text(
                      "Jenis Pembayaran: ${widget.paymentType}",
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "Total: Rp ${widget.total.toStringAsFixed(0)}",
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "Converted: ${widget.converted.toStringAsFixed(2)} ${widget.currency}",
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "Tanggal: ${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // =====================
            // PAYMENT METHOD
            // =====================

            DropdownButtonFormField(

              value: paymentMethod,

              decoration:
                  const InputDecoration(
                labelText:
                    "Metode Pembayaran",
              ),

              items: [

                "Bank Transfer",

                "E-Wallet",

                "QRIS",
              ].map((e) {

                return DropdownMenuItem(

                  value: e,

                  child: Text(e),
                );
              }).toList(),

              onChanged: (value) {

                setState(() {

                  paymentMethod =
                      value!;
                });
              },
            ),

            const SizedBox(
              height: 40,
            ),

            // =====================
            // PAY BUTTON
            // =====================

            SizedBox(

              width:
                  double.infinity,

              height: 50,

              child:
                  ElevatedButton(

                onPressed:
                    isLoading
                        ? null
                        : handlePayment,

                child:
                    isLoading

                        ? const CircularProgressIndicator()

                        : const Text(
                            "Bayar Sekarang",
                          ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}