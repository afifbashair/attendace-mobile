class MeetingModel {

  final int id;

  final int courseId;

  final String title;

  final String type;

  final String? content;

  final String startTime;

  final String endTime;

  MeetingModel({

    required this.id,

    required this.courseId,

    required this.title,

    required this.type,

    this.content,

    required this.startTime,

    required this.endTime,
  });

  factory MeetingModel.fromJson(
    Map<String, dynamic> json,
  ) {

    return MeetingModel(

      id: json["id"],

      courseId:
          json["course_id"],

      title:
          json["title"] ?? "",

      type:
          json["type"] ?? "",

      content:
          json["content"],

      startTime:
          json["start_time"] ?? "",

      endTime:
          json["end_time"] ?? "",
    );
  }
}