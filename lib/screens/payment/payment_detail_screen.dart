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

  Future handlePayment()
      async {

    setState(() {
      isLoading = true;
    });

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

    final now =
        DateTime.now();

    return Scaffold(

      body: Column(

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

                SafeArea(

                  bottom: false,

                  child: Row(

                    children: [

                      IconButton(

                        onPressed: () {

                          Navigator.pop(
                            context,
                          );
                        },

                        icon:
                            const Icon(

                          Icons.arrow_back,

                          color:
                              Colors.white,
                        ),
                      ),

                      const SizedBox(
                        width: 8,
                      ),

                      const Expanded(

                        child: Text(

                          "Detail Pembayaran",

                          style:
                              TextStyle(

                            color:
                                Colors.white,

                            fontSize:
                                26,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 8,
                ),

                Container(

                  padding:
                      const EdgeInsets.symmetric(

                    horizontal:
                        12,

                    vertical:
                        6,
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

                  child: Text(

                    widget.paymentType,

                    style:
                        const TextStyle(

                      color:
                          Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),

          Expanded(

            child: ListView(

              padding:
                  const EdgeInsets.all(
                16,
              ),

              children: [

                // =====================
                // INVOICE
                // =====================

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

                          "Invoice",

                          style:
                              TextStyle(

                            fontSize:
                                22,

                            fontWeight:
                                FontWeight.bold,
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        _buildRow(
                          "Jenis",
                          widget.paymentType,
                        ),

                        _buildRow(
                          "Total",
                          "Rp ${widget.total.toStringAsFixed(0)}",
                        ),

                        _buildRow(
                          "Konversi",
                          "${widget.converted.toStringAsFixed(2)} ${widget.currency}",
                        ),

                        _buildRow(
                          "Tanggal",
                          "${now.day}/${now.month}/${now.year}",
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                // =====================
                // PAYMENT METHOD
                // =====================

                DropdownButtonFormField(

                  value:
                      paymentMethod,

                  decoration:
                      inputDecoration(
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

                  onChanged:
                      (value) {

                    setState(() {

                      paymentMethod =
                          value!;
                    });
                  },
                ),

                const SizedBox(
                  height: 30,
                ),

                SizedBox(

                  height: 50,

                  child:
                      ElevatedButton(

                    onPressed:
                        isLoading

                            ? null

                            : handlePayment,

                    child:
                        isLoading

                            ? const SizedBox(

                                width:
                                    24,

                                height:
                                    24,

                                child:
                                    CircularProgressIndicator(
                                  strokeWidth:
                                      2,
                                ),
                              )

                            : const Text(
                                "Bayar Sekarang",
                              ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRow(
    String title,
    String value,
  ) {

    return Padding(

      padding:
          const EdgeInsets.only(
        bottom: 12,
      ),

      child: Row(

        mainAxisAlignment:
            MainAxisAlignment
                .spaceBetween,

        children: [

          Text(
            title,
          ),

          Flexible(

            child: Text(

              value,

              textAlign:
                  TextAlign.right,

              style:
                  const TextStyle(

                fontWeight:
                    FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}