import 'package:flutter/material.dart';

import '../../services/ai_service.dart';

class AIChatScreen
    extends StatefulWidget {

  const AIChatScreen({
    super.key,
  });

  @override
  State<AIChatScreen>
      createState() =>
          _AIChatScreenState();
}

class _AIChatScreenState
    extends State<AIChatScreen> {

  final controller =
      TextEditingController();

  final List<Map<String, String>>
      chats = [];

  bool isLoading = false;

  // =========================
  // SEND CHAT
  // =========================

  Future sendChat()
      async {

    if (controller.text.isEmpty)
      return;

    final message =
        controller.text;

    setState(() {

      chats.add({
        "role": "user",
        "text": message,
      });

      isLoading = true;
    });

    controller.clear();

    try {

      final reply =
          await AIService()
              .chat(message);

      setState(() {

        chats.add({
          "role": "ai",
          "text": reply,
        });
      });

    } catch (e) {

      setState(() {

        chats.add({
          "role": "ai",
          "text":
              "AI gagal menjawab",
        });
      });

    } finally {

      setState(() {
        isLoading = false;
      });
    }
  }

  // =========================
  // UI
  // =========================

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "AI Assistant",
        ),
      ),

      body: Column(

        children: [

          // =====================
          // CHAT LIST
          // =====================

          Expanded(

            child: ListView.builder(

              itemCount:
                  chats.length,

              itemBuilder:
                  (
                    context,
                    index,
                  ) {

                final chat =
                    chats[index];

                final isUser =
                    chat["role"] ==
                        "user";

                return Align(

                  alignment:

                      isUser

                          ? Alignment
                              .centerRight

                          : Alignment
                              .centerLeft,

                  child: Container(

                    margin:
                        const EdgeInsets.all(
                      8,
                    ),

                    padding:
                        const EdgeInsets.all(
                      12,
                    ),

                    decoration:
                        BoxDecoration(

                      color:

                          isUser

                              ? Colors
                                  .blue

                              : Colors
                                  .grey[300],

                      borderRadius:
                          BorderRadius.circular(
                        12,
                      ),
                    ),

                    child: Text(

                      chat["text"]!,

                      style: TextStyle(

                        color:

                            isUser

                                ? Colors.white

                                : Colors.black,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),

          // =====================
          // INPUT
          // =====================

          Padding(

            padding:
                const EdgeInsets.all(
              10,
            ),

            child: Row(

              children: [

                Expanded(

                  child: TextField(

                    controller:
                        controller,

                    decoration:
                        const InputDecoration(
                      hintText:
                          "Tanya AI...",
                    ),
                  ),
                ),

                IconButton(

                  onPressed:

                      isLoading
                          ? null
                          : sendChat,

                  icon: const Icon(
                    Icons.send,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}