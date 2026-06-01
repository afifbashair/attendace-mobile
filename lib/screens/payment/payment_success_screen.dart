import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../home/home_screen.dart';
import '../../services/notification_service.dart';

class PaymentSuccessScreen extends StatefulWidget {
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
  State<PaymentSuccessScreen> createState() =>
      _PaymentSuccessScreenState();
}

class _PaymentSuccessScreenState
    extends State<PaymentSuccessScreen> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() async {

      // =====================
      // SIMPAN KE HIVE
      // =====================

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

      // =====================
      // NOTIFIKASI
      // =====================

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

              const Icon(
                Icons.check_circle,
                size: 120,
                color: Colors.green,
              ),

              const SizedBox(
                height: 20,
              ),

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

              Card(
                elevation: 3,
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
                        "Jenis: ${widget.paymentType}",
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        "Total: ${widget.currency} ${widget.total.toStringAsFixed(2)}",
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        "Metode: ${widget.paymentMethod}",
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      const Text(
                        "Status: LUNAS",
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(
                height: 40,
              ),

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