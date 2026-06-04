import 'package:flutter/material.dart';

import 'payment_detail_screen.dart';
import 'payment_history_screen.dart';

class PaymentScreen extends StatefulWidget {

  const PaymentScreen({
    super.key,
  });

  @override
  State<PaymentScreen> createState() =>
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

  void calculate() {

    double amount = 0;

    if (paymentType == "Seminar") {

      amount = 500000;

    } else if (paymentType == "UKT") {

      amount =
          double.tryParse(
                nominalController.text,
              ) ??
              0;

    } else {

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

  InputDecoration inputDecoration(
    String label,
  ) {

    return InputDecoration(

      labelText: label,

      filled: true,

      fillColor:
          Colors.grey.shade100,

      border:
          OutlineInputBorder(

        borderRadius:
            BorderRadius.circular(
          16,
        ),

        borderSide:
            BorderSide.none,
      ),
    );
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Column(

      children: [

        // =====================
        // HEADER
        // =====================

        Container(

          width: double.infinity,

          padding:
              const EdgeInsets.all(
            20,
          ),

          decoration:
              BoxDecoration(

            color:
                Theme.of(context)
                    .primaryColor,

            borderRadius:
                const BorderRadius.only(

              bottomLeft:
                  Radius.circular(
                24,
              ),

              bottomRight:
                  Radius.circular(
                24,
              ),
            ),
          ),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              const Text(

                "Smart Attendance",

                style: TextStyle(

                  color:
                      Colors.white,

                  fontSize: 16,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              const Text(

                "Pembayaran",

                style: TextStyle(

                  color:
                      Colors.white,

                  fontSize: 28,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              Container(

                padding:
                    const EdgeInsets.symmetric(

                  horizontal: 12,

                  vertical: 6,
                ),

                decoration:
                    BoxDecoration(

                  color:
                      Colors.white24,

                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),

                child: const Text(

                  "3 Jenis Pembayaran",

                  style: TextStyle(
                    color:
                        Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),

        Expanded(

          child:
              ListView(

            padding:
                const EdgeInsets.all(
              16,
            ),

            children: [

              DropdownButtonFormField(

                value:
                    paymentType,

                decoration:
                    inputDecoration(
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

                onChanged:
                    (value) {

                  setState(() {

                    paymentType =
                        value!;
                  });

                  calculate();
                },
              ),

              const SizedBox(
                height: 16,
              ),

              if (paymentType ==
                  "UKT")

                TextField(

                  controller:
                      nominalController,

                  keyboardType:
                      TextInputType.number,

                  onChanged:
                      (_) =>
                          calculate(),

                  decoration:
                      inputDecoration(
                    "Nominal UKT",
                  ),
                ),

              if (paymentType ==
                  "Mata Kuliah")

                TextField(

                  controller:
                      sksController,

                  keyboardType:
                      TextInputType.number,

                  onChanged:
                      (_) =>
                          calculate(),

                  decoration:
                      inputDecoration(
                    "Jumlah SKS",
                  ),
                ),

              if (paymentType !=
                  "Seminar")

                const SizedBox(
                  height: 16,
                ),

              DropdownButtonFormField(

                value:
                    currency,

                decoration:
                    inputDecoration(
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

                onChanged:
                    (value) {

                  setState(() {

                    currency =
                        value!;
                  });

                  calculate();
                },
              ),

              const SizedBox(
                height: 20,
              ),

              Card(

                elevation: 4,

                shape:
                    RoundedRectangleBorder(

                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),
                ),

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

                        "Rincian Pembayaran",

                        style: TextStyle(

                          fontSize: 20,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      Text(
                        "Jenis : $paymentType",
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      Text(
                        "Total : Rp ${total.toStringAsFixed(0)}",
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      Text(
                        "Konversi : ${converted.toStringAsFixed(2)} $currency",
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(
                height: 24,
              ),

              SizedBox(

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

              const SizedBox(
                height: 12,
              ),

              SizedBox(

                height: 50,

                child:
                    ElevatedButton.icon(

                  icon:
                      const Icon(
                    Icons.history,
                  ),

                  label:
                      const Text(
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
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}