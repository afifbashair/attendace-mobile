import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../models/course_model.dart';
import '../../models/meeting_model.dart';

import '../../services/meeting_service.dart';
import '../../services/attendance_service.dart';

import '../../utils/timezone_helper.dart';
import '../../utils/storage_helper.dart';

import '../../services/notification_service.dart';

class MeetingScreen extends StatefulWidget {

  final CourseModel course;

  const MeetingScreen({
    super.key,
    required this.course,
  });

  @override
  State<MeetingScreen> createState() =>
      _MeetingScreenState();
}

class _MeetingScreenState
    extends State<MeetingScreen> {
  String timezone = "WIB";

  List<MeetingModel> meetings = [];

  bool isLoading = true;

  // =========================
  // FETCH MEETING
  // =========================

  Future fetchMeetings() async {

    try {

      final data =
          await MeetingService()
              .getMeetings(
        widget.course.id,
      );

      setState(() {

        meetings = data;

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

  Future loadTimezone()
    async {

  final tz =
      await StorageHelper
          .getTimezone();

  setState(() {

    timezone = tz;
  });
}

  // =========================
  // LOCATION PERMISSION
  // =========================

  Future<bool>
      requestLocationPermission()
      async {

    bool serviceEnabled =
        await Geolocator
            .isLocationServiceEnabled();

    if (!serviceEnabled) {

      throw Exception(
        "GPS tidak aktif",
      );
    }

    LocationPermission permission =
        await Geolocator
            .checkPermission();

    if (permission ==
        LocationPermission.denied) {

      permission =
          await Geolocator
              .requestPermission();

      if (permission ==
          LocationPermission.denied) {

        throw Exception(
          "Izin lokasi ditolak",
        );
      }
    }

    if (permission ==
        LocationPermission
            .deniedForever) {

      throw Exception(
        "Permission ditolak permanen",
      );
    }

    return true;
  }

  // =========================
  // CHECK IN
  // =========================

  Future handleCheckIn(
    MeetingModel meeting,
  ) async {

    try {

      // =====================
      // PERMISSION
      // =====================

      await requestLocationPermission();

      // =====================
      // GET LOCATION
      // =====================

      Position position =
          await Geolocator
              .getCurrentPosition();

      // =====================
      // API CHECK IN
      // =====================

      final message =
          await AttendanceService()
              .checkIn(

        meetingId:
            meeting.id,

        courseId:
            widget.course.id,

        // sementara hardcode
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
            meeting.title,
      );

      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(

        SnackBar(
          content: Text(
            message,
          ),
        ),
      );

    } catch (e) {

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

    fetchMeetings();

    loadTimezone();
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      appBar: AppBar(
        title: Text(
          widget.course.name,
        ),
      ),

      body:
          isLoading

              ? const Center(
                  child:
                      CircularProgressIndicator(),
                )

              : meetings.isEmpty

                  ? const Center(
                      child: Text(
                        "Belum ada meeting",
                      ),
                    )

                  : ListView.builder(

                      itemCount:
                          meetings.length,

                      itemBuilder:
                          (
                            context,
                            index,
                          ) {

                        final meeting =
                            meetings[index];

                        final now =
                            DateTime.now();

                        DateTime start =
                            DateTime.tryParse(
                                  meeting.startTime
                                      .replaceAll(" ", "T"),
                                ) ??
                                DateTime.now();

                        DateTime end =
                            DateTime.tryParse(
                                  meeting.endTime
                                      .replaceAll(" ", "T"),
                                ) ??
                                DateTime.now();

                        final isOpen =
                            now.isAfter(
                                  start,
                                ) &&
                                now.isBefore(
                                  end,
                                );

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
                                Icon(

                              meeting.type ==
                                      "attendance"

                                  ? Icons
                                      .location_on

                                  : Icons
                                      .menu_book,
                            ),

                            title: Text(
                              meeting.title,
                            ),

                            subtitle:
                                Column(

                              crossAxisAlignment:
                                  CrossAxisAlignment
                                      .start,

                              children: [

                                Text(
                                  meeting.type,
                                ),

                                Text(
                                  TimezoneHelper
                                      .formatDateTime(
                                    start,
                                    timezone,
                                  ),
                                ),
                              ],
                            ),

                            trailing:

                                meeting.type ==
                                        "attendance"

                                    ? ElevatedButton(

                                        onPressed:

                                            isOpen

                                                ? () =>
                                                    handleCheckIn(
                                                      meeting,
                                                    )

                                                : null,

                                        child: Text(

                                          isOpen

                                              ? "Check In"

                                              : "Ditutup",
                                        ),
                                      )

                                    : const Icon(
                                        Icons
                                            .menu_book,
                                      ),

                            onTap: () {},
                          ),
                        );
                      },
                    ),
    );
  }
}