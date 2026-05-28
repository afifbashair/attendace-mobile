import 'dart:async';

import 'package:flutter/material.dart';

import 'package:sensors_plus/sensors_plus.dart';

class SensorScreen
    extends StatefulWidget {

  const SensorScreen({
    super.key,
  });

  @override
  State<SensorScreen>
      createState() =>
          _SensorScreenState();
}

class _SensorScreenState
    extends State<SensorScreen> {

  // =========================
  // SENSOR VALUE
  // =========================

  double accelX = 0;

  double accelY = 0;

  double accelZ = 0;

  double gyroX = 0;

  double gyroY = 0;

  double gyroZ = 0;

  String movementStatus =
      "Stabil";

  StreamSubscription?
      accelerometerSubscription;

  StreamSubscription?
      gyroscopeSubscription;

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

          accelX = event.x;

          accelY = event.y;

          accelZ = event.z;

          // DETECT MOVEMENT
          final total =
              event.x.abs() +
              event.y.abs() +
              event.z.abs();

          if (total > 20) {

            movementStatus =
                "Device Bergerak";
          } else {

            movementStatus =
                "Device Stabil";
          }
        });
      },
    );
  }

  // =========================
  // GYROSCOPE
  // =========================

  void listenGyroscope() {

    gyroscopeSubscription =
        gyroscopeEvents.listen(

      (event) {

        setState(() {

          gyroX = event.x;

          gyroY = event.y;

          gyroZ = event.z;
        });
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

    gyroscopeSubscription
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

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Sensor Monitor",
        ),
      ),

      body: Padding(

        padding:
            const EdgeInsets.all(
          20,
        ),

        child: ListView(

          children: [

            // =====================
            // STATUS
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

                      "Status Device",

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(

                      movementStatus,

                      style:
                          const TextStyle(
                        fontSize: 24,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // =====================
            // ACCELEROMETER
            // =====================

            Card(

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

                    const Text(

                      "Accelerometer",

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "X: ${accelX.toStringAsFixed(2)}",
                    ),

                    Text(
                      "Y: ${accelY.toStringAsFixed(2)}",
                    ),

                    Text(
                      "Z: ${accelZ.toStringAsFixed(2)}",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 20,
            ),

            // =====================
            // GYROSCOPE
            // =====================

            Card(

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

                    const Text(

                      "Gyroscope",

                      style: TextStyle(
                        fontSize: 20,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      "X: ${gyroX.toStringAsFixed(2)}",
                    ),

                    Text(
                      "Y: ${gyroY.toStringAsFixed(2)}",
                    ),

                    Text(
                      "Z: ${gyroZ.toStringAsFixed(2)}",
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