import 'package:flutter/material.dart';

import '../course/course_screen.dart';
import '../history/history_screen.dart';
// import '../converter/converter_screen.dart';
import '../profile/profile_screen.dart';
import '../payment/payment_screen.dart';
// import '../sensor/sensor_screen.dart';
import '../game/quiz_game_screen.dart';
import '../ai/ai_chat_screen.dart';
import '../tpm/tpm_feedback_screen.dart';


class HomeScreen
    extends StatefulWidget {

  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen>
      createState() =>
          _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  int currentIndex = 0;

  final List<Widget> pages = [

    const CourseScreen(),

    const HistoryScreen(),

    const PaymentScreen(),

    const QuizGameScreen(),

    const TpmFeedbackScreen(),

    const ProfileScreen(),

    const AIChatScreen(),

    // const SensorScreen(),
  ];

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      body: SafeArea(
        child:
            pages[currentIndex],
      ),

      bottomNavigationBar:
          BottomNavigationBar(

        type:
            BottomNavigationBarType.fixed,

        currentIndex:
            currentIndex,

        onTap: (index) {

          setState(() {
            currentIndex =
                index;
          });
        },

        items: const [

          BottomNavigationBarItem(
            icon:
                Icon(Icons.school),
            label:
                "Course",
          ),

          BottomNavigationBarItem(
            icon:
                Icon(Icons.history),
            label:
                "History",
          ),

          BottomNavigationBarItem(
            icon:
                Icon(Icons.payment),
            label:
                "Payment",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.games),
            label: "Quiz",
          ),

          // BottomNavigationBarItem(
          //   icon: Icon(Icons.sensors),
          //   label: "Sensor",
          // ),

          BottomNavigationBarItem(
            icon: Icon(Icons.feedback),
            label: "TPM",
          ),

          BottomNavigationBarItem(
            icon:
                Icon(Icons.person),
            label:
                "Profile",
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.smart_toy),
            label: "AI",
          ),
        ],
      ),
    );
  }
}