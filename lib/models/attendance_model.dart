class AttendanceModel {

  final int id;

  final String meetingName;

  final String courseName;

  final String checkInTime;

  AttendanceModel({

    required this.id,

    required this.meetingName,

    required this.courseName,

    required this.checkInTime,
  });

  factory AttendanceModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return AttendanceModel(

      id: json["id"],

      meetingName:
          json["meeting_name"] ?? "",

      courseName:
          json["course_name"] ?? "",

      checkInTime:
          json["check_in_time"] ?? "",
    );
  }
}