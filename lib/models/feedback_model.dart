class FeedbackModel {

  final String name;
  final String impression;
  final String suggestion;
  final String createdAt;

  FeedbackModel({
    required this.name,
    required this.impression,
    required this.suggestion,
    required this.createdAt,
  });

  Map<String, dynamic> toJson() {
    return {
      "name": name,
      "impression": impression,
      "suggestion": suggestion,
      "createdAt": createdAt,
    };
  }

  factory FeedbackModel.fromJson(
    Map<dynamic, dynamic> json,
  ) {
    return FeedbackModel(
      name: json["name"],
      impression: json["impression"],
      suggestion: json["suggestion"],
      createdAt: json["createdAt"],
    );
  }
}