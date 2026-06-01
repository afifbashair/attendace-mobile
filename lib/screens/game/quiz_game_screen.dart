import 'dart:async';

import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class QuizGameScreen extends StatefulWidget {
  const QuizGameScreen({
    super.key,
  });

  @override
  State<QuizGameScreen> createState() =>
      _QuizGameScreenState();
}

class _QuizGameScreenState
    extends State<QuizGameScreen> {

  // =========================
  // SENSOR DATA
  // =========================

  double xAccel = 0;
  double yAccel = 0;
  double zAccel = 0;

  double xGyro = 0;
  double yGyro = 0;
  double zGyro = 0;

  int bonusPoint = 0;

  StreamSubscription?
      accelerometerSubscription;

  StreamSubscription?
      gyroSubscription;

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

  // =========================
  // INIT
  // =========================

  @override
  void initState() {

    super.initState();

    listenAccelerometer();

    listenGyroscope();
  }

  // =========================
  // ACCELEROMETER
  // =========================

  void listenAccelerometer() {

    accelerometerSubscription =
        accelerometerEvents.listen(

      (event) {

        setState(() {

          xAccel = event.x;
          yAccel = event.y;
          zAccel = event.z;
        });

        if (answered) return;

        // Miring kiri = A
        if (event.x > 7) {

          answerQuestion("A");
        }

        // Miring kanan = B
        else if (event.x < -7) {

          answerQuestion("B");
        }
      },
    );
  }

  // =========================
  // GYROSCOPE
  // =========================

  void listenGyroscope() {

    gyroSubscription =
        gyroscopeEvents.listen(

      (event) {

        setState(() {

          xGyro = event.x;
          yGyro = event.y;
          zGyro = event.z;
        });

        // Bonus jika HP diputar
        if (event.y.abs() > 3) {

          bonusPoint++;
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
          "✅ Jawaban Benar";
    } else {

      resultText =
          "❌ Jawaban Salah";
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

          final totalScore =
              score +
              bonusPoint;

          showDialog(

            context: context,

            builder: (_) {

              return AlertDialog(

                title: const Text(
                  "Quiz Selesai",
                ),

                content: Column(

                  mainAxisSize:
                      MainAxisSize.min,

                  children: [

                    Text(
                      "Jawaban Benar: $score",
                    ),

                    Text(
                      "Bonus Gyroscope: $bonusPoint",
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "Total Score: $totalScore",
                    ),
                  ],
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

    gyroSubscription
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

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(
          20,
        ),

        child: Column(

          children: [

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
              height: 30,
            ),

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
              height: 30,
            ),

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

            const SizedBox(
              height: 30,
            ),

            // =====================
            // ACCELEROMETER
            // =====================

            Card(

              child: Padding(

                padding:
                    const EdgeInsets.all(
                  16,
                ),

                child: Column(

                  children: [

                    const Text(
                      "Accelerometer",
                    ),

                    Text(
                      "X: ${xAccel.toStringAsFixed(2)}",
                    ),

                    Text(
                      "Y: ${yAccel.toStringAsFixed(2)}",
                    ),

                    Text(
                      "Z: ${zAccel.toStringAsFixed(2)}",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 10,
            ),

            // =====================
            // GYROSCOPE
            // =====================

            Card(

              child: Padding(

                padding:
                    const EdgeInsets.all(
                  16,
                ),

                child: Column(

                  children: [

                    const Text(
                      "Gyroscope",
                    ),

                    Text(
                      "X: ${xGyro.toStringAsFixed(2)}",
                    ),

                    Text(
                      "Y: ${yGyro.toStringAsFixed(2)}",
                    ),

                    Text(
                      "Z: ${zGyro.toStringAsFixed(2)}",
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "Bonus Point: $bonusPoint",
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}