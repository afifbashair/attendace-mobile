import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../home/home_screen.dart';
import '../../services/notification_service.dart';

class PaymentSuccessScreen
    extends StatefulWidget {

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
  State<PaymentSuccessScreen>
      createState() =>
          _PaymentSuccessScreenState();
}

class _PaymentSuccessScreenState
    extends State<PaymentSuccessScreen> {

  @override
  void initState() {

    super.initState();

    Future.microtask(() async {

      final paymentBox =
          Hive.box("payments");

      await paymentBox.add({

        "type":
            widget.paymentType,

        "amount":
            widget.total,

        "method":
            widget.paymentMethod,

        "currency":
            widget.currency,

        "status":
            "LUNAS",

        "createdAt":
            DateTime.now()
                .toIso8601String(),
      });

      await NotificationService
          .showNotification(

        title:
            "Pembayaran Berhasil",

        body:
            "${widget.paymentType} telah dibayar",
      );
    });
  }

  @override
  Widget build(
    BuildContext context,
  ) {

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

            child: SafeArea(

              bottom: false,

              child: Column(

                crossAxisAlignment:
                    CrossAxisAlignment
                        .start,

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

                    "Pembayaran Berhasil",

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

                      "Status: LUNAS",

                      style:
                          TextStyle(

                        color:
                            Colors.white,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          Expanded(

            child: Padding(

              padding:
                  const EdgeInsets.all(
                20,
              ),

              child: Column(

                children: [

                  const SizedBox(
                    height: 30,
                  ),

                  const Icon(

                    Icons.check_circle,

                    size: 120,

                    color: Colors.green,
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  const Text(

                    "Transaksi Berhasil",

                    style: TextStyle(

                      fontSize: 24,

                      fontWeight:
                          FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 30,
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

                        children: [

                          _buildRow(
                            "Jenis",
                            widget.paymentType,
                          ),

                          _buildRow(
                            "Total",
                            "${widget.currency} ${widget.total.toStringAsFixed(2)}",
                          ),

                          _buildRow(
                            "Metode",
                            widget.paymentMethod,
                          ),

                          _buildRow(
                            "Status",
                            "LUNAS",
                          ),

                          _buildRow(
                            "Tanggal",
                            "${DateTime.now().day}/${DateTime.now().month}/${DateTime.now().year}",
                          ),
                        ],
                      ),
                    ),
                  ),

                  const Spacer(),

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
        bottom: 14,
      ),

      child: Row(

        mainAxisAlignment:
            MainAxisAlignment
                .spaceBetween,

        children: [

          Text(title),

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