import 'package:flutter/material.dart';

import '../../models/course_model.dart';

import '../../services/course_service.dart';
import 'package:smart_attendance_mobile/screens/course/meeting_screen.dart';

class CourseScreen
    extends StatefulWidget {

  const CourseScreen({
    super.key,
  });

  @override
  State<CourseScreen>
      createState() =>
          _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  String searchKeyword = "";

  List<CourseModel>
      courses = [];

  bool isLoading = true;

  // =========================
  // FETCH COURSE
  // =========================

  Future fetchCourses()
      async {

    try {

      final data =
          await CourseService()
              .getCourses();

      setState(() {

        courses = data;

        isLoading = false;
      });

    } catch (e) {

      setState(() {
        isLoading = false;
      });

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(

        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }
  }

  @override
  void initState() {

    super.initState();

    fetchCourses();
  }

@override
Widget build(
  BuildContext context,
) {

  final filteredCourses =
      courses.where((course) {

    return course.name
        .toLowerCase()
        .contains(
          searchKeyword
              .toLowerCase(),
        );

  }).toList();

  return isLoading

      ? const Center(
          child:
              CircularProgressIndicator(),
        )

      : courses.isEmpty

          ? const Center(
              child: Text(
                "Tidak ada course",
              ),
            )

          : Column(

              children: [

                Container(

                  width: double.infinity,

                  padding: const EdgeInsets.all(20),

                  decoration: BoxDecoration(

                    color:
                        Theme.of(context)
                            .primaryColor,

                    borderRadius:
                        const BorderRadius.only(

                      bottomLeft:
                          Radius.circular(24),

                      bottomRight:
                          Radius.circular(24),
                    ),
                  ),

                  child: Column(

                    crossAxisAlignment:
                        CrossAxisAlignment.start,

                    children: [

                      const Text(

                        "Smart Attendance",

                        style: TextStyle(

                          color: Colors.white,

                          fontSize: 16,
                        ),
                      ),

                      const SizedBox(
                        height: 8,
                      ),

                      const Text(

                        "Daftar Mata Kuliah",

                        style: TextStyle(

                          color: Colors.white,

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
                          horizontal: 12,
                          vertical: 6,
                        ),

                        decoration: BoxDecoration(

                          color:
                              Colors.white24,

                          borderRadius:
                              BorderRadius.circular(
                            20,
                          ),
                        ),

                        child: Text(

                          "${filteredCourses.length} Course",

                          style: const TextStyle(
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                // =====================
                // SEARCH
                // =====================

                Padding(

                  padding: const EdgeInsets.all(
                    16,
                  ),

                  child: TextField(

                    onChanged: (value) {

                      setState(() {

                        searchKeyword =
                            value;
                      });
                    },

                    decoration:
                        InputDecoration(

                      hintText:
                          "Cari mata kuliah...",

                      filled: true,

                      fillColor:
                          Colors.grey.shade100,

                      prefixIcon:
                          const Icon(
                        Icons.search,
                      ),

                      suffixIcon:
                          const Icon(
                        Icons.filter_list,
                      ),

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

                const SizedBox(
                  height: 10,
                ),

                Padding(

                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),

                  child: Align(

                    alignment:
                        Alignment
                            .centerLeft,

                    child: Text(
                      "Hasil: ${filteredCourses.length}",
                    ),
                  ),
                ),

                Expanded(

                  child:
                  
                      ListView.builder(

                    itemCount:
                        filteredCourses
                            .length,

                    itemBuilder:
                        (
                          context,
                          index,
                        ) {

                      final course =
                          filteredCourses[
                              index];

                      return Card(

                        margin:
                            const EdgeInsets.symmetric(
                          horizontal:
                              16,

                          vertical:
                              8,
                        ),

                        child:
                            Card(

                              elevation: 4,

                              margin:
                                  const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 8,
                              ),

                              shape:
                                  RoundedRectangleBorder(

                                borderRadius:
                                    BorderRadius.circular(
                                  20,
                                ),
                              ),

                              child: InkWell(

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
                                              MeetingScreen(
                                        course: course,
                                      ),
                                    ),
                                  );
                                },

                                child: Padding(

                                  padding:
                                      const EdgeInsets.all(
                                    16,
                                  ),

                                  child: Row(

                                    children: [

                                      Container(

                                        width: 60,
                                        height: 60,

                                        decoration:
                                            BoxDecoration(

                                          color:
                                              Colors.blue.shade100,

                                          borderRadius:
                                              BorderRadius.circular(
                                            16,
                                          ),
                                        ),

                                        child: const Icon(

                                          Icons.menu_book,

                                          size: 30,
                                        ),
                                      ),

                                      const SizedBox(
                                        width: 16,
                                      ),

                                      Expanded(

                                        child: Column(

                                          crossAxisAlignment:
                                              CrossAxisAlignment
                                                  .start,

                                          children: [

                                            Text(

                                              course.name,

                                              style:
                                                  const TextStyle(

                                                fontSize: 18,

                                                fontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ),

                                            const SizedBox(
                                              height: 6,
                                            ),

                                            Text(

                                              course.description ??
                                                  "-",

                                              maxLines: 2,

                                              overflow:
                                                  TextOverflow
                                                      .ellipsis,

                                              style:
                                                  const TextStyle(
                                                color:
                                                    Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                      const Icon(
                                        Icons.arrow_forward_ios,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            )
                      );
                    },
                  ),
                ),
              ],
            );
}
}