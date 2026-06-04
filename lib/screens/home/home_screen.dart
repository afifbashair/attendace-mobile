import 'package:flutter/material.dart';

import '../course/course_screen.dart';
import '../history/history_screen.dart';
import '../payment/payment_screen.dart';
import '../profile/profile_screen.dart';
import '../game/quiz_game_screen.dart';
import '../ai/ai_chat_screen.dart';
import '../tpm/tpm_feedback_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
  });

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {
  int currentIndex = 0;

  final List<Widget> pages = const [

    CourseScreen(),

    HistoryScreen(),

    PaymentScreen(),

    ProfileScreen(),

    MoreScreen(),
  ];

  @override
  Widget build(
    BuildContext context,
  ) {
    return Scaffold(

      body: SafeArea(

        child: AnimatedSwitcher(

          duration:
              const Duration(
            milliseconds: 250,
          ),

          child: KeyedSubtree(

            key: ValueKey(
              currentIndex,
            ),

            child:
                pages[currentIndex],
          ),
        ),
      ),

      bottomNavigationBar:
          BottomNavigationBar(

        type:
            BottomNavigationBarType.fixed,

        elevation: 10,

        currentIndex:
            currentIndex,

        selectedItemColor:
            Theme.of(context)
                .primaryColor,

        unselectedItemColor:
            Colors.grey,

        showUnselectedLabels:
            true,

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

            icon:
                Icon(Icons.person),

            label:
                "Profile",
          ),

          BottomNavigationBarItem(

            icon:
                Icon(Icons.menu),

            label:
                "More",
          ),
        ],
      ),
    );
  }
}

// =====================================
// MORE SCREEN
// =====================================

class MoreScreen
    extends StatelessWidget {

  const MoreScreen({
    super.key,
  });

  @override
  Widget build(
    BuildContext context,
  ) {

    final menus = [

      {
        "title":
            "AI Assistant",

        "icon":
            Icons.smart_toy,

        "page":
            const AIChatScreen(),
      },

      {
        "title":
            "Quiz Game",

        "icon":
            Icons.games,

        "page":
            const QuizGameScreen(),
      },

      {
        "title":
            "TPM Feedback",

        "icon":
            Icons.feedback,

        "page":
            const TpmFeedbackScreen(),
      },
    ];

    return Column(

      children: [

        // HEADER

        Container(

          width: double.infinity,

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

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              const Text(

                "Smart Attendance",

                style: TextStyle(

                  color:
                      Colors.white,

                  fontSize: 16,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              const Text(

                "More Menu",

                style: TextStyle(

                  color:
                      Colors.white,

                  fontSize: 28,

                  fontWeight:
                      FontWeight.bold,
                ),
              ),

              const SizedBox(
                height: 10,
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

                child:
                    Text(

                  "${menus.length} Menu",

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

        const SizedBox(
          height: 12,
        ),

        Expanded(

          child:
              ListView.builder(

            itemCount:
                menus.length,

            itemBuilder:
                (
                  context,
                  index,
                ) {

              final menu =
                  menus[index];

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
                    InkWell(

                  borderRadius:
                      BorderRadius.circular(
                    20,
                  ),

                  onTap: () {

                    Navigator.push(

                      context,

                      MaterialPageRoute(

                        builder:
                            (_) =>
                                menu["page"]
                                    as Widget,
                      ),
                    );
                  },

                  child:
                      Padding(

                    padding:
                        const EdgeInsets.all(
                      16,
                    ),

                    child: Row(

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
                              Icon(

                            menu["icon"]
                                as IconData,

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
                              Text(

                            menu["title"]
                                as String,

                            style:
                                const TextStyle(

                              fontSize:
                                  18,

                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),

                        const Icon(

                          Icons
                              .arrow_forward_ios,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}