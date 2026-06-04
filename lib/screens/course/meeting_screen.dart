import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

import '../../models/course_model.dart';
import '../../models/meeting_model.dart';

import '../../services/meeting_service.dart';
import '../../services/attendance_service.dart';

import '../../utils/timezone_helper.dart';
import '../../utils/storage_helper.dart';

import '../../services/notification_service.dart';
import '../course/meeting_detail_screen.dart';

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
Widget build(BuildContext context) {

  return Scaffold(

    appBar: AppBar(
      title: Text(widget.course.name),
    ),

    body: isLoading

        ? const Center(
            child: CircularProgressIndicator(),
          )

        : meetings.isEmpty

            ? const Center(
                child: Text(
                  "Belum ada meeting",
                ),
              )

            : Column(

                children: [

                  // =====================
                  // HEADER
                  // =====================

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

                        Text(

                          widget.course.name,

                          style:
                              const TextStyle(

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

                            "${meetings.length} Meeting",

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

                    child: RefreshIndicator(

                      onRefresh:
                          fetchMeetings,

                      child:
                          ListView.builder(

                        itemCount:
                            meetings.length,

                        itemBuilder:
                            (
                              context,
                              index,
                            ) {

                          final meeting =
                              meetings[index];

                          final start =
                              DateTime.tryParse(

                                    meeting.startTime
                                        .replaceAll(
                                      " ",
                                      "T",
                                    ),
                                  ) ??
                                  DateTime.now();

                          final end =
                              DateTime.tryParse(

                                    meeting.endTime
                                        .replaceAll(
                                      " ",
                                      "T",
                                    ),
                                  ) ??
                                  DateTime.now();

                          final isOpen =

                              DateTime.now()
                                      .isAfter(
                                    start,
                                  ) &&

                                  DateTime.now()
                                      .isBefore(
                                    end,
                                  );

                          final isAttendance =

                              meeting.type
                                      .toLowerCase() ==
                                  "attendance";

                          return Card(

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

                                    builder: (_) =>

                                        MeetingDetailScreen(

                                      course:
                                          widget.course,

                                      meeting:
                                          meeting,
                                    ),
                                  ),
                                );
                              },

                              child: Padding(

                                padding:
                                    const EdgeInsets.all(
                                  16,
                                ),

                                child: Column(

                                  children: [

                                    Row(

                                      children: [

                                        Container(

                                          width: 60,

                                          height: 60,

                                          decoration:
                                              BoxDecoration(

                                            color:
                                                isAttendance

                                                    ? Colors.green
                                                        .shade100

                                                    : Colors.orange
                                                        .shade100,

                                            borderRadius:
                                                BorderRadius.circular(
                                              16,
                                            ),
                                          ),

                                          child: Icon(

                                            isAttendance

                                                ? Icons.location_on

                                                : Icons.menu_book,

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

                                                meeting.title,

                                                style:
                                                    const TextStyle(

                                                  fontSize:
                                                      18,

                                                  fontWeight:
                                                      FontWeight.bold,
                                                ),
                                              ),

                                              const SizedBox(
                                                height: 6,
                                              ),

                                              Container(

                                                padding:
                                                    const EdgeInsets.symmetric(

                                                  horizontal:
                                                      10,

                                                  vertical:
                                                      4,
                                                ),

                                                decoration:
                                                    BoxDecoration(

                                                  color:
                                                      isAttendance

                                                          ? Colors.green
                                                              .withOpacity(
                                                            0.15,
                                                          )

                                                          : Colors.orange
                                                              .withOpacity(
                                                            0.15,
                                                          ),

                                                  borderRadius:
                                                      BorderRadius.circular(
                                                    12,
                                                  ),
                                                ),

                                                child: Text(

                                                  meeting.type
                                                      .toUpperCase(),

                                                  style:
                                                      TextStyle(

                                                    color:
                                                        isAttendance

                                                            ? Colors.green

                                                            : Colors.orange,

                                                    fontWeight:
                                                        FontWeight.bold,
                                                  ),
                                                ),
                                              ),

                                              const SizedBox(
                                                height: 8,
                                              ),

                                              Text(

                                                TimezoneHelper
                                                    .formatDateTime(

                                                  start,

                                                  timezone,
                                                ),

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

                                          Icons
                                              .arrow_forward_ios,
                                        ),
                                      ],
                                    ),

                                    // =====================
                                    // BUTTON CHECK IN
                                    // =====================

                                    if (isAttendance)

                                      Padding(

                                        padding:
                                            const EdgeInsets.only(

                                          top: 16,
                                        ),

                                        child: SizedBox(

                                          width:
                                              double.infinity,

                                          child:
                                              ElevatedButton.icon(

                                            onPressed:

                                                isOpen

                                                    ? () async {

                                                        await handleCheckIn(
                                                          meeting,
                                                        );
                                                      }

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
                                      ),
                                  ],
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
    );
  }
}