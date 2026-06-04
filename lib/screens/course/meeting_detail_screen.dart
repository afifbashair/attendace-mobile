import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../models/course_model.dart';
import '../../models/meeting_model.dart';

import '../../services/attendance_service.dart';
import '../../services/notification_service.dart';

class MeetingDetailScreen extends StatefulWidget {

  final CourseModel course;

  final MeetingModel meeting;

  const MeetingDetailScreen({

    super.key,

    required this.course,

    required this.meeting,
  });

  @override
  State<MeetingDetailScreen> createState() =>
      _MeetingDetailScreenState();
}

class _MeetingDetailScreenState
    extends State<MeetingDetailScreen> {

  Future<void> handleCheckIn() async {

    try {

      Position position =
          await Geolocator.getCurrentPosition();

      final message =
          await AttendanceService()
              .checkIn(

        meetingId:
            widget.meeting.id,

        courseId:
            widget.course.id,

        campusId: 1,

        latitude:
            position.latitude,

        longitude:
            position.longitude,
      );

      await NotificationService
          .showNotification(

        title:
            "Presensi Berhasil",

        body:
            widget.meeting.title,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(message),
        ),
      );

    } catch (e) {

      ScaffoldMessenger.of(context)
          .showSnackBar(

        SnackBar(
          content: Text(
            e.toString(),
          ),
        ),
      );
    }
  }

  @override
Widget build(BuildContext context) {

  final start =
      DateTime.tryParse(
        widget.meeting.startTime
            .replaceAll(" ", "T"),
      ) ??
      DateTime.now();

  final end =
      DateTime.tryParse(
        widget.meeting.endTime
            .replaceAll(" ", "T"),
      ) ??
      DateTime.now();

  final isAttendance =
      widget.meeting.type
              .toLowerCase() ==
          "attendance";

  final isOpen =
      DateTime.now().isAfter(start) &&
      DateTime.now().isBefore(end);

  return Scaffold(

    body: Column(

      children: [

        // =====================
        // HEADER
        // =====================

        Container(

          width: double.infinity,

          padding:
              const EdgeInsets.fromLTRB(
            20,
            60,
            20,
            20,
          ),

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

              Row(

                children: [

                  IconButton(

                    onPressed: () {
                      Navigator.pop(
                        context,
                      );
                    },

                    icon: const Icon(

                      Icons.arrow_back,

                      color:
                          Colors.white,
                    ),
                  ),

                  const SizedBox(
                    width: 8,
                  ),

                  const Text(

                    "Smart Attendance",

                    style: TextStyle(

                      color:
                          Colors.white,

                      fontSize: 16,
                    ),
                  ),
                ],
              ),

              const SizedBox(
                height: 10,
              ),

              Text(

                widget.meeting.title,

                style:
                    const TextStyle(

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

                  horizontal: 12,

                  vertical: 6,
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

                child: Text(

                  widget.meeting.type
                      .toUpperCase(),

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

        Expanded(

          child: SingleChildScrollView(

            padding:
                const EdgeInsets.all(16),

            child: Column(

              children: [

                // =====================
                // INFO
                // =====================

                Card(

                  elevation: 4,

                  shape:
                      RoundedRectangleBorder(

                    borderRadius:
                        BorderRadius.circular(
                      20,
                    ),
                  ),

                  child: Padding(

                    padding:
                        const EdgeInsets.all(
                      16,
                    ),

                    child: Column(

                      crossAxisAlignment:
                          CrossAxisAlignment
                              .start,

                      children: [

                        const Text(

                          "Informasi Meeting",

                          style:
                              TextStyle(

                            fontSize: 18,

                            fontWeight:
                                FontWeight
                                    .bold,
                          ),
                        ),

                        const SizedBox(
                          height: 16,
                        ),

                        ListTile(

                          leading:
                              const Icon(
                            Icons.schedule,
                          ),

                          title:
                              const Text(
                            "Mulai",
                          ),

                          subtitle:
                              Text(
                            start.toString(),
                          ),
                        ),

                        ListTile(

                          leading:
                              const Icon(
                            Icons.event,
                          ),

                          title:
                              const Text(
                            "Selesai",
                          ),

                          subtitle:
                              Text(
                            end.toString(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),

                const SizedBox(
                  height: 16,
                ),

                // =====================
                // MATERIAL
                // =====================

                if (!isAttendance)

                  Card(

                    elevation: 4,

                    shape:
                        RoundedRectangleBorder(

                      borderRadius:
                          BorderRadius.circular(
                        20,
                      ),
                    ),

                    child: Padding(

                      padding:
                          const EdgeInsets.all(
                        16,
                      ),

                      child: Column(

                        crossAxisAlignment:
                            CrossAxisAlignment
                                .start,

                        children: [

                          const Text(

                            "Materi Pertemuan",

                            style:
                                TextStyle(

                              fontSize: 18,

                              fontWeight:
                                  FontWeight
                                      .bold,
                            ),
                          ),

                          const SizedBox(
                            height: 16,
                          ),

                          SelectableText(

                            widget.meeting
                                    .content ??
                                "-",
                          ),
                        ],
                      ),
                    ),
                  ),

                // =====================
                // ATTENDANCE
                // =====================

                if (isAttendance)

                  Column(

                    children: [

                      const SizedBox(
                        height: 20,
                      ),

                      SizedBox(

                        width:
                            double.infinity,

                        child:
                            ElevatedButton.icon(

                          onPressed:

                              isOpen

                                  ? handleCheckIn

                                  : null,

                          icon:
                              const Icon(
                            Icons
                                .fingerprint,
                          ),

                          label: Text(

                            isOpen

                                ? "Check In Sekarang"

                                : "Presensi Ditutup",
                          ),
                        ),
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      ],
    ),
  );
}
}