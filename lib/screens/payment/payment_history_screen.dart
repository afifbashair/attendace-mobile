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

          return Column(

            children: [

              // =====================
              // HEADER
              // =====================

              Container(

                width:
                    double.infinity,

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

                      Row(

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

                          const Expanded(

                            child: Text(

                              "Riwayat Pembayaran",

                              style:
                                  TextStyle(

                                color:
                                    Colors.white,

                                fontSize:
                                    26,

                                fontWeight:
                                    FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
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

                          "${box.length} Transaksi",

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
              ),

              // =====================
              // CONTENT
              // =====================

              Expanded(

                child:
                    box.isEmpty

                        ? const Center(

                            child: Column(

                              mainAxisAlignment:
                                  MainAxisAlignment.center,

                              children: [

                                Icon(

                                  Icons.receipt_long,

                                  size: 80,

                                  color:
                                      Colors.grey,
                                ),

                                SizedBox(
                                  height: 16,
                                ),

                                Text(

                                  "Belum ada pembayaran",

                                  style:
                                      TextStyle(
                                    fontSize:
                                        16,
                                  ),
                                ),
                              ],
                            ),
                          )

                        : ListView.builder(

                            padding:
                                const EdgeInsets.only(
                              top: 12,
                            ),

                            itemCount:
                                box.length,

                            itemBuilder:
                                (
                                  context,
                                  index,
                                ) {

                              final item =
                                  box.getAt(
                                box.length -
                                    1 -
                                    index,
                              );

                              final createdAt =
                                  DateTime.tryParse(
                                item["createdAt"],
                              );

                              return Card(

                                elevation:
                                    4,

                                margin:
                                    const EdgeInsets.symmetric(

                                  horizontal:
                                      16,

                                  vertical:
                                      8,
                                ),

                                shape:
                                    RoundedRectangleBorder(

                                  borderRadius:
                                      BorderRadius.circular(
                                    20,
                                  ),
                                ),

                                child:
                                    Padding(

                                  padding:
                                      const EdgeInsets.all(
                                    16,
                                  ),

                                  child:
                                      Row(

                                    children: [

                                      Container(

                                        width:
                                            60,

                                        height:
                                            60,

                                        decoration:
                                            BoxDecoration(

                                          color:
                                              Colors.blue
                                                  .shade100,

                                          borderRadius:
                                              BorderRadius.circular(
                                            16,
                                          ),
                                        ),

                                        child:
                                            const Icon(

                                          Icons.payment,

                                          size:
                                              30,
                                        ),
                                      ),

                                      const SizedBox(
                                        width:
                                            16,
                                      ),

                                      Expanded(

                                        child:
                                            Column(

                                          crossAxisAlignment:
                                              CrossAxisAlignment
                                                  .start,

                                          children: [

                                            Text(

                                              item["type"],

                                              style:
                                                  const TextStyle(

                                                fontSize:
                                                    18,

                                                fontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ),

                                            const SizedBox(
                                              height:
                                                  6,
                                            ),

                                            Text(
                                              item["method"],
                                            ),

                                            const SizedBox(
                                              height:
                                                  4,
                                            ),

                                            Text(

                                              "Rp ${item["amount"]}",

                                              style:
                                                  const TextStyle(

                                                fontWeight:
                                                    FontWeight.w600,
                                              ),
                                            ),

                                            const SizedBox(
                                              height:
                                                  8,
                                            ),

                                            Text(

                                              createdAt !=
                                                      null

                                                  ? "${createdAt.day}/${createdAt.month}/${createdAt.year} "
                                                    "${createdAt.hour.toString().padLeft(2, '0')}:${createdAt.minute.toString().padLeft(2, '0')}"

                                                  : "-",

                                              style:
                                                  const TextStyle(

                                                color:
                                                    Colors.grey,

                                                fontSize:
                                                    12,
                                              ),
                                            ),
                                          ],
                                        ),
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
                                              Colors.green
                                                  .withOpacity(
                                            0.15,
                                          ),

                                          borderRadius:
                                              BorderRadius.circular(
                                            20,
                                          ),
                                        ),

                                        child:
                                            const Text(

                                          "LUNAS",

                                          style:
                                              TextStyle(

                                            color:
                                                Colors.green,

                                            fontWeight:
                                                FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
              ),
            ],
          );
        },
      ),
    );
  }
}