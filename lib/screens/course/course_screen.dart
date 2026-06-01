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

                const Padding(

                  padding:
                      EdgeInsets.all(
                    16,
                  ),

                  child: Align(

                    alignment:
                        Alignment
                            .centerLeft,

                    child: Text(

                      "Daftar Course",

                      style: TextStyle(
                        fontSize: 24,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                // =====================
                // SEARCH
                // =====================

                Padding(

                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 16,
                  ),

                  child: TextField(

                    decoration:
                        InputDecoration(

                      hintText:
                          "Cari course...",

                      prefixIcon:
                          const Icon(
                        Icons.search,
                      ),

                      border:
                          OutlineInputBorder(
                        borderRadius:
                            BorderRadius.circular(
                          12,
                        ),
                      ),
                    ),

                    onChanged:
                        (value) {

                      setState(() {

                        searchKeyword =
                            value;
                      });
                    },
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
                            ListTile(

                          leading:
                              const Icon(
                            Icons.school,
                          ),

                          title: Text(
                            course.name,
                          ),

                          subtitle:
                              Text(
                            course
                                    .description ??
                                "",
                          ),

                          trailing:
                              const Icon(
                            Icons.arrow_forward_ios,
                          ),

                          onTap: () {

                            Navigator.push(

                              context,

                              MaterialPageRoute(

                                builder:
                                    (_) =>
                                        MeetingScreen(
                                  course:
                                      course,
                                ),
                              ),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ],
            );
}
}