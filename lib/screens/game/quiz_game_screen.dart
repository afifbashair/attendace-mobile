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

  final questions = [
    {
      "question":
          "Apa singkatan GPS?",
      "A":
          "Global Positioning System",
      "B":
          "Great Position Signal",
      "answer": "A",
    },
    {
      "question":
          "Apa fungsi JWT?",
      "A":
          "Autentikasi",
      "B":
          "Memperbesar gambar",
      "answer": "A",
    },
    {
      "question":
          "Apa fungsi GPS?",
      "A":
          "Melacak lokasi",
      "B":
          "Menghapus data",
      "answer": "A",
    },
  ];

  int currentIndex = 0;
  int score = 0;

  bool answered = false;

  String resultText = "";

  @override
  void initState() {
    super.initState();

    listenAccelerometer();
    listenGyroscope();
  }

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

        if (event.x > 7) {
          answerQuestion("A");
        } else if (event.x < -7) {
          answerQuestion("B");
        }
      },
    );
  }

  void listenGyroscope() {
    gyroSubscription =
        gyroscopeEvents.listen(
      (event) {
        setState(() {
          xGyro = event.x;
          yGyro = event.y;
          zGyro = event.z;
        });

        if (event.y.abs() > 3) {
          bonusPoint++;
        }
      },
    );
  }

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
        if (!mounted) return;

        if (currentIndex <
            questions.length - 1) {
          setState(() {
            currentIndex++;

            answered = false;

            resultText = "";
          });
        } else {
          final totalScore =
              score + bonusPoint;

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
                      "Jawaban Benar : $score",
                    ),
                    Text(
                      "Bonus Sensor : $bonusPoint",
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "Total Score : $totalScore",
                      style:
                          const TextStyle(
                        fontWeight:
                            FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ],
                ),
                actions: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pop(
                        context,
                      );
                    },
                    child:
                        const Text("OK"),
                  ),
                ],
              );
            },
          );
        }
      },
    );
  }

  @override
  void dispose() {
    accelerometerSubscription
        ?.cancel();

    gyroSubscription?.cancel();

    super.dispose();
  }

  Widget buildAnswerCard({
    required String title,
    required String answer,
    required IconData icon,
  }) {
    return Card(
      elevation: 2,
      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),
      ),
      child: Padding(
        padding:
            const EdgeInsets.all(20),
        child: Column(
          children: [
            Icon(
              icon,
              size: 36,
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              title,
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              answer,
              textAlign:
                  TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  Widget sensorCard({
    required String title,
    required double x,
    required double y,
    required double z,
  }) {
    return Card(
      shape:
          RoundedRectangleBorder(
        borderRadius:
            BorderRadius.circular(
          16,
        ),
      ),
      child: Padding(
        padding:
            const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(
              title,
              style:
                  const TextStyle(
                fontWeight:
                    FontWeight.bold,
              ),
            ),
            const SizedBox(
              height: 10,
            ),
            Text(
              "X : ${x.toStringAsFixed(2)}",
            ),
            Text(
              "Y : ${y.toStringAsFixed(2)}",
            ),
            Text(
              "Z : ${z.toStringAsFixed(2)}",
            ),
          ],
        ),
      ),
    );
  }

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
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding:
              const EdgeInsets.all(
            16,
          ),
          child: Column(
            children: [
              LinearProgressIndicator(
                value:
                    (currentIndex + 1) /
                    questions.length,
              ),

              const SizedBox(
                height: 16,
              ),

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
                    20,
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Soal ${currentIndex + 1}/${questions.length}",
                      ),

                      const SizedBox(
                        height: 10,
                      ),

                      Text(
                        question["question"]
                            .toString(),
                        textAlign:
                            TextAlign.center,
                        style:
                            const TextStyle(
                          fontSize: 22,
                          fontWeight:
                              FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              buildAnswerCard(
                title:
                    "Miring Kiri (A)",
                answer:
                    question["A"]
                        .toString(),
                icon:
                    Icons.arrow_back,
              ),

              const SizedBox(
                height: 16,
              ),

              buildAnswerCard(
                title:
                    "Miring Kanan (B)",
                answer:
                    question["B"]
                        .toString(),
                icon:
                    Icons.arrow_forward,
              ),

              const SizedBox(
                height: 20,
              ),

              Text(
                resultText,
                style:
                    const TextStyle(
                  fontSize: 22,
                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 10,
              ),

              Card(
                child: Padding(
                  padding:
                      const EdgeInsets.all(
                    16,
                  ),
                  child: Column(
                    children: [
                      Text(
                        "Score : $score",
                      ),
                      Text(
                        "Bonus : $bonusPoint",
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(
                height: 20,
              ),

              sensorCard(
                title:
                    "Accelerometer",
                x: xAccel,
                y: yAccel,
                z: zAccel,
              ),

              sensorCard(
                title:
                    "Gyroscope",
                x: xGyro,
                y: yGyro,
                z: zGyro,
              ),

              const SizedBox(
                height: 20,
              ),

              const Text(
                "Miringkan HP ke kiri atau kanan untuk menjawab",
                textAlign:
                    TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}