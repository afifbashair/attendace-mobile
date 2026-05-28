import 'dart:async';

import 'package:flutter/material.dart';

import 'package:sensors_plus/sensors_plus.dart';

class QuizGameScreen
    extends StatefulWidget {

  const QuizGameScreen({
    super.key,
  });

  @override
  State<QuizGameScreen>
      createState() =>
          _QuizGameScreenState();
}

class _QuizGameScreenState
    extends State<QuizGameScreen> {

  // =========================
  // QUIZ DATA
  // =========================

  final questions = [

    {
      "question":
          "Apa singkatan GPS?",

      "A":
          "Global Positioning System",

      "B":
          "Great Position Signal",

      "answer":
          "A",
    },

    {
      "question":
          "Apa fungsi JWT?",

      "A":
          "Autentikasi",

      "B":
          "Memperbesar gambar",

      "answer":
          "A",
    },

    {
      "question":
          "Apa fungsi GPS?",

      "A":
          "Melacak lokasi",

      "B":
          "Menghapus data",

      "answer":
          "A",
    },
  ];

  int currentIndex = 0;

  int score = 0;

  bool answered = false;

  String resultText = "";

  StreamSubscription?
      accelerometerSubscription;

  // =========================
  // INIT
  // =========================

  @override
  void initState() {

    super.initState();

    listenAccelerometer();
  }

  // =========================
  // SENSOR
  // =========================

  void listenAccelerometer() {

    accelerometerSubscription =
        accelerometerEvents.listen(

      (event) {

        if (answered) return;

        // MIRING KIRI
        if (event.x > 7) {

          answerQuestion("A");
        }

        // MIRING KANAN
        else if (event.x < -7) {

          answerQuestion("B");
        }
      },
    );
  }

  // =========================
  // ANSWER
  // =========================

  void answerQuestion(
    String answer,
  ) {

    answered = true;

    final correct =
        questions[currentIndex]
            ["answer"];

    if (answer == correct) {

      score++;

      resultText =
          "Jawaban Benar";
    } else {

      resultText =
          "Jawaban Salah";
    }

    setState(() {});

    Future.delayed(

      const Duration(
        seconds: 2,
      ),

      () {

        if (currentIndex <
            questions.length - 1) {

          setState(() {

            currentIndex++;

            answered = false;

            resultText = "";
          });

        } else {

          showDialog(

            context: context,

            builder: (_) {

              return AlertDialog(

                title: const Text(
                  "Quiz Selesai",
                ),

                content: Text(
                  "Score: $score / ${questions.length}",
                ),

                actions: [

                  TextButton(

                    onPressed: () {

                      Navigator.pop(
                        context,
                      );

                      Navigator.pop(
                        context,
                      );
                    },

                    child: const Text(
                      "OK",
                    ),
                  ),
                ],
              );
            },
          );
        }
      },
    );
  }

  // =========================
  // DISPOSE
  // =========================

  @override
  void dispose() {

    accelerometerSubscription
        ?.cancel();

    super.dispose();
  }

  // =========================
  // UI
  // =========================

  @override
  Widget build(
    BuildContext context,
  ) {

    final question =
        questions[currentIndex];

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Quiz Motion Game",
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(
          20,
        ),

        child: Column(

          mainAxisAlignment:
              MainAxisAlignment
                  .center,

          children: [

            // =====================
            // QUESTION
            // =====================

            Text(

              question["question"]
                  .toString(),

              textAlign:
                  TextAlign.center,

              style: const TextStyle(
                fontSize: 24,
                fontWeight:
                    FontWeight.bold,
              ),
            ),

            const SizedBox(
              height: 40,
            ),

            // =====================
            // OPTION A
            // =====================

            Card(

              child: Padding(

                padding:
                    const EdgeInsets.all(
                  20,
                ),

                child: Column(

                  children: [

                    const Text(

                      "Miring Kiri",

                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      question["A"]
                          .toString(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // =====================
            // OPTION B
            // =====================

            Card(

              child: Padding(

                padding:
                    const EdgeInsets.all(
                  20,
                ),

                child: Column(

                  children: [

                    const Text(

                      "Miring Kanan",

                      style: TextStyle(
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      question["B"]
                          .toString(),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 40,
            ),

            // =====================
            // RESULT
            // =====================

            Text(

              resultText,

              style: const TextStyle(
                fontSize: 24,
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            const Text(
              "Gunakan gerakan HP untuk menjawab",
            ),
          ],
        ),
      ),
    );
  }
}