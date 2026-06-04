import 'package:flutter/material.dart';

import '../../services/ai_service.dart';

class AIChatScreen extends StatefulWidget {
  const AIChatScreen({
    super.key,
  });

  @override
  State<AIChatScreen> createState() =>
      _AIChatScreenState();
}

class _AIChatScreenState
    extends State<AIChatScreen> {

  final controller =
      TextEditingController();

  final scrollController =
      ScrollController();

  final List<Map<String, String>>
      chats = [];

  bool isLoading = false;

  // =========================
  // SEND CHAT
  // =========================

  Future sendChat() async {

    if (controller.text.trim().isEmpty) {
      return;
    }

    final message =
        controller.text.trim();

    setState(() {

      chats.add({

        "role": "user",

        "text": message,
      });

      isLoading = true;
    });

    controller.clear();

    scrollToBottom();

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
              "Maaf, AI tidak dapat menjawab saat ini.",
        });
      });

    } finally {

      setState(() {
        isLoading = false;
      });

      scrollToBottom();
    }
  }

  void scrollToBottom() {

    Future.delayed(
      const Duration(milliseconds: 300),
      () {

        if (!scrollController.hasClients) {
          return;
        }

        scrollController.animateTo(

          scrollController.position.maxScrollExtent,

          duration:
              const Duration(milliseconds: 300),

          curve: Curves.easeOut,
        );
      },
    );
  }

  @override
  void dispose() {

    controller.dispose();

    scrollController.dispose();

    super.dispose();
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    final primaryColor =
        Theme.of(context).primaryColor;

    return Scaffold(

      body: SafeArea(

        child: Column(

          children: [

            // =====================
            // HEADER
            // =====================

            Container(

              width: double.infinity,

              padding:
                  const EdgeInsets.all(24),

              decoration: BoxDecoration(

                color: primaryColor,

                borderRadius:
                    const BorderRadius.only(

                  bottomLeft:
                      Radius.circular(30),

                  bottomRight:
                      Radius.circular(30),
                ),
              ),

              child: const Column(

                crossAxisAlignment:
                    CrossAxisAlignment.start,

                children: [

                  Row(

                    children: [

                      Icon(
                        Icons.smart_toy,
                        color: Colors.white,
                        size: 32,
                      ),

                      SizedBox(width: 12),

                      Text(

                        "AI Assistant",

                        style: TextStyle(

                          color: Colors.white,

                          fontSize: 24,

                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 8),

                  Text(

                    "Tanyakan apa saja kepada AI",

                    style: TextStyle(
                      color: Colors.white70,
                    ),
                  ),
                ],
              ),
            ),

            // =====================
            // EMPTY STATE
            // =====================

            if (chats.isEmpty)

              Expanded(

                child: Center(

                  child: Column(

                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children: const [

                      Icon(
                        Icons.smart_toy_outlined,
                        size: 80,
                        color: Colors.grey,
                      ),

                      SizedBox(height: 12),

                      Text(

                        "Mulai percakapan dengan AI",

                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),
                    ],
                  ),
                ),
              )

            else

              Expanded(

                child: ListView.builder(

                  controller:
                      scrollController,

                  padding:
                      const EdgeInsets.all(16),

                  itemCount:

                      chats.length +

                          (isLoading ? 1 : 0),

                  itemBuilder:
                      (context, index) {

                    if (isLoading &&
                        index ==
                            chats.length) {

                      return Align(

                        alignment:
                            Alignment.centerLeft,

                        child: Container(

                          margin:
                              const EdgeInsets.only(
                            bottom: 10,
                          ),

                          padding:
                              const EdgeInsets.all(
                            12,
                          ),

                          decoration:
                              BoxDecoration(

                            color:
                                Colors.grey.shade200,

                            borderRadius:
                                BorderRadius.circular(
                              16,
                            ),
                          ),

                          child:
                              const SizedBox(

                            width: 20,

                            height: 20,

                            child:
                                CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          ),
                        ),
                      );
                    }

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

                        constraints:
                            const BoxConstraints(
                          maxWidth: 300,
                        ),

                        margin:
                            const EdgeInsets.only(
                          bottom: 10,
                        ),

                        padding:
                            const EdgeInsets.all(
                          14,
                        ),

                        decoration:
                            BoxDecoration(

                          color:

                              isUser

                                  ? primaryColor

                                  : Colors.grey
                                      .shade200,

                          borderRadius:
                              BorderRadius.circular(
                            18,
                          ),
                        ),

                        child: Text(

                          chat["text"] ?? "",

                          style: TextStyle(

                            color:

                                isUser

                                    ? Colors.white

                                    : Colors.black87,

                            fontSize: 15,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

            // =====================
            // INPUT AREA
            // =====================

            Container(

              padding:
                  const EdgeInsets.all(16),

              decoration: BoxDecoration(

                color: Colors.white,

                boxShadow: [

                  BoxShadow(

                    color: Colors.black12,

                    blurRadius: 10,

                    offset:
                        const Offset(0, -2),
                  ),
                ],
              ),

              child: Row(

                children: [

                  Expanded(

                    child: TextField(

                      controller:
                          controller,

                      textInputAction:
                          TextInputAction.send,

                      onSubmitted: (_) {

                        if (!isLoading) {
                          sendChat();
                        }
                      },

                      decoration:
                          InputDecoration(

                        hintText:
                            "Tanya AI...",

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
                      ),
                    ),
                  ),

                  const SizedBox(width: 10),

                  SizedBox(

                    width: 52,

                    height: 52,

                    child: ElevatedButton(

                      onPressed:

                          isLoading

                              ? null

                              : sendChat,

                      style:
                          ElevatedButton.styleFrom(

                        shape:
                            RoundedRectangleBorder(

                          borderRadius:
                              BorderRadius.circular(
                            16,
                          ),
                        ),
                      ),

                      child: const Icon(
                        Icons.send,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}