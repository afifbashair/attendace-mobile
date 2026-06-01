import 'package:flutter/material.dart';

import 'payment_detail_screen.dart';
import 'payment_history_screen.dart';

class PaymentScreen
    extends StatefulWidget {

  const PaymentScreen({
    super.key,
  });

  @override
  State<PaymentScreen>
      createState() =>
          _PaymentScreenState();
}

class _PaymentScreenState
    extends State<PaymentScreen> {

  String paymentType =
      "Seminar";

  String currency =
      "IDR";

  final nominalController =
      TextEditingController();

  final sksController =
      TextEditingController();

  double total = 500000;

  double converted = 500000;

  final rates = {

    "IDR": 1.0,

    "USD": 16500.0,

    "EUR": 18000.0,
  };

  // =========================
  // CALCULATE
  // =========================

  void calculate() {

    double amount = 0;

    // SEMINAR
    if (paymentType ==
        "Seminar") {

      amount = 500000;
    }

    // UKT
    else if (paymentType ==
        "UKT") {

      amount =
          double.tryParse(
                nominalController
                    .text,
              ) ??
              0;
    }

    // MATA KULIAH
    else {

      final sks =
          int.tryParse(
                sksController.text,
              ) ??
              0;

      amount =
          sks * 100000;
    }

    final result =
        amount /
        rates[currency]!;

    setState(() {

      total = amount;

      converted = result;
    });
  }

  @override
  void initState() {

    super.initState();

    calculate();
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Payment",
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
            // PAYMENT TYPE
            // =====================

            DropdownButtonFormField(

              value: paymentType,

              decoration:
                  const InputDecoration(
                labelText:
                    "Jenis Pembayaran",
              ),

              items: [

                "Seminar",

                "UKT",

                "Mata Kuliah",
              ].map((e) {

                return DropdownMenuItem(

                  value: e,

                  child: Text(e),
                );
              }).toList(),

              onChanged: (value) {

                setState(() {

                  paymentType =
                      value!;
                });

                calculate();
              },
            ),

            const SizedBox(
              height: 20,
            ),

            // =====================
            // UKT INPUT
            // =====================

            if (paymentType ==
                "UKT")

              TextField(

                controller:
                    nominalController,

                keyboardType:
                    TextInputType
                        .number,

                onChanged: (_) =>
                    calculate(),

                decoration:
                    const InputDecoration(

                  labelText:
                      "Nominal UKT",

                  border:
                      OutlineInputBorder(),
                ),
              ),

            // =====================
            // SKS INPUT
            // =====================

            if (paymentType ==
                "Mata Kuliah")

              TextField(

                controller:
                    sksController,

                keyboardType:
                    TextInputType
                        .number,

                onChanged: (_) =>
                    calculate(),

                decoration:
                    const InputDecoration(

                  labelText:
                      "Jumlah SKS",

                  border:
                      OutlineInputBorder(),
                ),
              ),

            const SizedBox(
              height: 20,
            ),

            // =====================
            // CURRENCY
            // =====================

            DropdownButtonFormField(

              value: currency,

              decoration:
                  const InputDecoration(
                labelText:
                    "Mata Uang",
              ),

              items:
                  rates.keys.map(
                (e) {

                  return DropdownMenuItem(

                    value: e,

                    child: Text(e),
                  );
                },
              ).toList(),

              onChanged: (value) {

                setState(() {

                  currency =
                      value!;
                });

                calculate();
              },
            ),

            const SizedBox(
              height: 30,
            ),

            // =====================
            // RESULT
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

                      "Rincian",

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "Jenis: $paymentType",
                    ),

                    Text(
                      "Total IDR: Rp ${total.toStringAsFixed(0)}",
                    ),

                    Text(
                      "Converted: ${converted.toStringAsFixed(2)} $currency",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 30,
            ),

            // =====================
            // NEXT BUTTON
            // =====================

            SizedBox(

              width:
                  double.infinity,

              height: 50,

              child:
                  ElevatedButton(

                onPressed: () {

                  Navigator.push(

                    context,

                    MaterialPageRoute(

                      builder:
                          (_) =>
                              PaymentDetailScreen(

                        paymentType:
                            paymentType,

                        total:
                            total,

                        converted:
                            converted,

                        currency:
                            currency,
                      ),
                    ),
                  );
                },

                child: const Text(
                  "Lanjut Pembayaran",
                ),
              ),
            ),

            ElevatedButton.icon(

              icon: const Icon(
                Icons.history,
              ),

              label: const Text(
                "Riwayat Pembayaran",
              ),

              onPressed: () {

                Navigator.push(

                  context,

                  MaterialPageRoute(

                    builder:
                        (_) =>
                            const PaymentHistoryScreen(),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}