import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';

import '../../services/notification_service.dart';

class TpmFeedbackScreen extends StatefulWidget {
  const TpmFeedbackScreen({
    super.key,
  });

  @override
  State<TpmFeedbackScreen> createState() =>
      _TpmFeedbackScreenState();
}

class _TpmFeedbackScreenState
    extends State<TpmFeedbackScreen> {
  final nameController =
      TextEditingController();

  final impressionController =
      TextEditingController();

  final suggestionController =
      TextEditingController();

  final box =
      Hive.box("feedbacks");

  Future<void> saveFeedback() async {
    if (nameController.text.isEmpty ||
        impressionController.text.isEmpty ||
        suggestionController.text.isEmpty) {
      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            "Semua field wajib diisi",
          ),
        ),
      );
      return;
    }

    await box.add({
      "name": nameController.text,
      "impression":
          impressionController.text,
      "suggestion":
          suggestionController.text,
      "createdAt":
          DateTime.now()
              .toIso8601String(),
    });

    await NotificationService
        .showNotification(
      title: "Feedback TPM",
      body:
          "Terima kasih atas masukan Anda",
    );

    if (!mounted) return;

    ScaffoldMessenger.of(context)
        .showSnackBar(
      const SnackBar(
        content: Text(
          "Terima kasih atas masukan Anda",
        ),
      ),
    );

    nameController.clear();
    impressionController.clear();
    suggestionController.clear();
  }

  String formatDate(
    String date,
  ) {
    try {
      final dt =
          DateTime.parse(date);

      return
          "${dt.day}/${dt.month}/${dt.year} "
          "${dt.hour.toString().padLeft(2, '0')}:"
          "${dt.minute.toString().padLeft(2, '0')}";
    } catch (_) {
      return date;
    }
  }

  @override
  void dispose() {
    nameController.dispose();
    impressionController.dispose();
    suggestionController.dispose();
    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "TPM Feedback",
        ),
      ),

      body: SafeArea(
        child: ValueListenableBuilder(
          valueListenable:
              box.listenable(),
          builder:
              (
                context,
                Box box,
                _,
              ) {
            return ListView(
              padding:
                  const EdgeInsets.all(
                16,
              ),
              children: [

                // HEADER

                Container(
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
                        BorderRadius.circular(
                      20,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment
                            .start,
                    children: [

                      const Text(
                        "Saran & Kesan TPM",
                        style:
                            TextStyle(
                          color:
                              Colors
                                  .white,
                          fontSize:
                              22,
                          fontWeight:
                              FontWeight
                                  .bold,
                        ),
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      Text(
                        "${box.length} Feedback",
                        style:
                            const TextStyle(
                          color: Colors
                              .white70,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(
                  height: 20,
                ),

                // FORM

                Card(
                  shape:
                      RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.circular(
                      16,
                    ),
                  ),
                  child: Padding(
                    padding:
                        const EdgeInsets.all(
                      16,
                    ),
                    child: Column(
                      children: [

                        TextField(
                          controller:
                              nameController,
                          decoration:
                              const InputDecoration(
                            labelText:
                                "Nama",
                            prefixIcon:
                                Icon(
                              Icons.person,
                            ),
                            border:
                                OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(
                          height: 16,
                        ),

                        TextField(
                          controller:
                              impressionController,
                          maxLines: 3,
                          decoration:
                              const InputDecoration(
                            labelText:
                                "Kesan",
                            prefixIcon:
                                Icon(
                              Icons.favorite,
                            ),
                            border:
                                OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(
                          height: 16,
                        ),

                        TextField(
                          controller:
                              suggestionController,
                          maxLines: 3,
                          decoration:
                              const InputDecoration(
                            labelText:
                                "Saran",
                            prefixIcon:
                                Icon(
                              Icons.lightbulb,
                            ),
                            border:
                                OutlineInputBorder(),
                          ),
                        ),

                        const SizedBox(
                          height: 20,
                        ),

                        SizedBox(
                          width:
                              double.infinity,
                          height: 50,
                          child:
                              ElevatedButton.icon(
                            onPressed:
                                saveFeedback,
                            icon:
                                const Icon(
                              Icons.send,
                            ),
                            label:
                                const Text(
                              "Kirim Feedback",
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 24,
                ),

                Row(
                  mainAxisAlignment:
                      MainAxisAlignment
                          .spaceBetween,
                  children: [

                    const Text(
                      "Riwayat Feedback",
                      style:
                          TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight
                                .bold,
                      ),
                    ),

                    if (box.isNotEmpty)
                      TextButton.icon(
                        onPressed:
                            () async {
                          await box.clear();
                        },
                        icon:
                            const Icon(
                          Icons.delete,
                        ),
                        label:
                            const Text(
                          "Hapus Semua",
                        ),
                      ),
                  ],
                ),

                const SizedBox(
                  height: 10,
                ),

                if (box.isEmpty)

                  Card(
                    child: Padding(
                      padding:
                          const EdgeInsets.all(
                        30,
                      ),
                      child: Column(
                        children: const [

                          Icon(
                            Icons.feedback_outlined,
                            size: 70,
                            color:
                                Colors.grey,
                          ),

                          SizedBox(
                            height: 12,
                          ),

                          Text(
                            "Belum ada feedback",
                          ),
                        ],
                      ),
                    ),
                  )

                else

                  ...List.generate(
                    box.length,
                    (index) {
                      final item =
                          box.getAt(
                        box.length -
                            1 -
                            index,
                      );

                      return Card(
                        elevation: 3,
                        margin:
                            const EdgeInsets.only(
                          bottom: 12,
                        ),
                        shape:
                            RoundedRectangleBorder(
                          borderRadius:
                              BorderRadius.circular(
                            16,
                          ),
                        ),
                        child:
                            Padding(
                          padding:
                              const EdgeInsets.all(
                            16,
                          ),
                          child:
                              Column(
                            crossAxisAlignment:
                                CrossAxisAlignment
                                    .start,
                            children: [

                              Row(
                                children: [

                                  CircleAvatar(
                                    backgroundColor:
                                        Theme.of(context)
                                            .primaryColor
                                            .withOpacity(
                                              .15,
                                            ),
                                    child:
                                        Icon(
                                      Icons
                                          .person,
                                      color:
                                          Theme.of(context)
                                              .primaryColor,
                                    ),
                                  ),

                                  const SizedBox(
                                    width:
                                        12,
                                  ),

                                  Expanded(
                                    child:
                                        Text(
                                      item["name"],
                                      style:
                                          const TextStyle(
                                        fontWeight:
                                            FontWeight.bold,
                                        fontSize:
                                            16,
                                      ),
                                    ),
                                  ),
                                ],
                              ),

                              const SizedBox(
                                height:
                                    12,
                              ),

                              Text(
                                "💬 Kesan",
                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              Text(
                                item["impression"],
                              ),

                              const SizedBox(
                                height:
                                    10,
                              ),

                              Text(
                                "💡 Saran",
                                style:
                                    const TextStyle(
                                  fontWeight:
                                      FontWeight.bold,
                                ),
                              ),

                              Text(
                                item["suggestion"],
                              ),

                              const SizedBox(
                                height:
                                    12,
                              ),

                              Text(
                                formatDate(
                                  item[
                                      "createdAt"],
                                ),
                                style:
                                    TextStyle(
                                  fontSize:
                                      12,
                                  color: Colors
                                      .grey[600],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
              ],
            );
          },
        ),
      ),
    );
  }
}