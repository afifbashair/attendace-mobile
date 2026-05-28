class TimezoneHelper {

  // =========================
  // TIMEZONE OFFSET
  // =========================

  static final Map<String, int>
      timezoneOffsets = {

    "WIB": 7,

    "WITA": 8,

    "WIT": 9,

    "London": 0,
  };

  // =========================
  // CONVERT TIME
  // =========================

  static DateTime convertTime(

    DateTime date,

    String timezone,
  ) {

    final offset =
        timezoneOffsets[
            timezone] ??
        7;

    // UTC
    final utc =
        date.toUtc();

    return utc.add(
      Duration(
        hours: offset,
      ),
    );
  }

  // =========================
  // FORMAT TIME
  // =========================

  static String formatDateTime(

    DateTime date,

    String timezone,
  ) {

    final converted =
        convertTime(
      date,
      timezone,
    );

    final day =
        converted.day
            .toString()
            .padLeft(2, "0");

    final month =
        converted.month
            .toString()
            .padLeft(2, "0");

    final year =
        converted.year;

    final hour =
        converted.hour
            .toString()
            .padLeft(2, "0");

    final minute =
        converted.minute
            .toString()
            .padLeft(2, "0");

    return "$day/$month/$year "
        "$hour:$minute";
  }
}