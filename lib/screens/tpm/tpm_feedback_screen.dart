import 'package:flutter/material.dart';
import 'package:hive_flutter/hive_flutter.dart';
import '../../services/notification_service.dart';

class TpmFeedbackScreen extends StatefulWidget {
  const TpmFeedbackScreen({super.key});

  @override
  State<TpmFeedbackScreen> createState() => _TpmFeedbackScreenState();
}

class _TpmFeedbackScreenState extends State<TpmFeedbackScreen> {
  final nameController = TextEditingController();
  final impressionController = TextEditingController();
  final suggestionController = TextEditingController();

  final box = Hive.box("feedbacks");

  Future<void> saveFeedback() async {
    if (nameController.text.isEmpty ||
        impressionController.text.isEmpty ||
        suggestionController.text.isEmpty) {
      await NotificationService.showNotification(
      title: "Feedback TPM",
      body: "Terima kasih atas masukan Anda",
    );
      return;
    }

    await box.add({
      "name": nameController.text,
      "impression": impressionController.text,
      "suggestion": suggestionController.text,
      "createdAt": DateTime.now().toIso8601String(),
    });

    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text("Terima kasih atas masukan Anda"),
      ),
    );

    nameController.clear();
    impressionController.clear();
    suggestionController.clear();
  }

  @override
  void dispose() {
    nameController.dispose();
    impressionController.dispose();
    suggestionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: true,

      appBar: AppBar(
        title: const Text("Saran & Kesan TPM"),
      ),

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ValueListenableBuilder(
            valueListenable: box.listenable(),
            builder: (context, Box box, _) {
              return ListView(
                children: [
                  TextField(
                    controller: nameController,
                    decoration: const InputDecoration(
                      labelText: "Nama",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  TextField(
                    controller: impressionController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: "Kesan",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 12),

                  TextField(
                    controller: suggestionController,
                    maxLines: 3,
                    decoration: const InputDecoration(
                      labelText: "Saran",
                      border: OutlineInputBorder(),
                    ),
                  ),

                  const SizedBox(height: 20),

                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () async {
                        await saveFeedback();
                      },
                      child: const Text("Kirim"),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Riwayat Saran & Kesan",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      TextButton(
                        onPressed: () async {
                          await box.clear();
                        },
                        child: const Text("Hapus Semua"),
                      ),
                    ],
                  ),

                  const Divider(),

                  if (box.isEmpty)
                    const Padding(
                      padding: EdgeInsets.all(24),
                      child: Center(
                        child: Text(
                          "Belum ada saran & kesan",
                        ),
                      ),
                    )
                  else
                    ...List.generate(
                      box.length,
                      (index) {
                        final item = box.getAt(index);

                        return Card(
                          margin: const EdgeInsets.symmetric(
                            vertical: 6,
                          ),
                          child: ListTile(
                            leading: const Icon(
                              Icons.feedback,
                            ),
                            title: Text(
                              item["name"] ?? "",
                            ),
                            subtitle: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                const SizedBox(height: 6),

                                Text(
                                  "Kesan: ${item["impression"]}",
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  "Saran: ${item["suggestion"]}",
                                ),

                                const SizedBox(height: 4),

                                Text(
                                  item["createdAt"] ?? "",
                                  style: const TextStyle(
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                            trailing: IconButton(
                              icon: const Icon(
                                Icons.delete,
                              ),
                              onPressed: () async {
                                await box.deleteAt(index);
                              },
                            ),
                          ),
                        );
                      },
                    ),

                  const SizedBox(height: 20),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}