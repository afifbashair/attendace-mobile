import 'package:flutter/material.dart';

import '../../models/attendance_model.dart';

import '../../services/history_service.dart';

class HistoryScreen
    extends StatefulWidget {

  const HistoryScreen({
    super.key,
  });

  @override
  State<HistoryScreen>
      createState() =>
          _HistoryScreenState();
}

class _HistoryScreenState
    extends State<HistoryScreen> {

  List<AttendanceModel>
      histories = [];

  List<AttendanceModel>
      filteredHistories = [];

  bool isLoading = true;

  final searchController =
      TextEditingController();

  // =========================
  // FETCH HISTORY
  // =========================

  Future fetchHistory()
      async {

    try {

      final data =
          await HistoryService()
              .getHistory();

      setState(() {

        histories = data;

        filteredHistories = data;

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

  // =========================
  // SEARCH
  // =========================

  void searchHistory(
    String keyword,
  ) {

    final result =
        histories.where(
      (item) {

        return item.meetingName
                .toLowerCase()

                .contains(
                  keyword
                      .toLowerCase(),
                ) ||

            item.courseName
                .toLowerCase()

                .contains(
                  keyword
                      .toLowerCase(),
                );
      },
    ).toList();

    setState(() {

      filteredHistories =
          result;
    });
  }

  @override
  void initState() {

    super.initState();

    fetchHistory();
  }

  @override
  Widget build(
    BuildContext context,
  ) {

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Riwayat Presensi",
        ),
      ),

      body: Column(

        children: [

          // =====================
          // SEARCH
          // =====================

          Padding(

            padding:
                const EdgeInsets.all(
              16,
            ),

            child: TextField(

              controller:
                  searchController,

              onChanged:
                  searchHistory,

              decoration:
                  InputDecoration(

                hintText:
                    "Cari history...",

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
            ),
          ),

          // =====================
          // LIST
          // =====================

          Expanded(

            child:
                isLoading

                    ? const Center(
                        child:
                            CircularProgressIndicator(),
                      )

                    : filteredHistories
                            .isEmpty

                        ? const Center(
                            child: Text(
                              "Belum ada history",
                            ),
                          )

                        : ListView.builder(

                            itemCount:
                                filteredHistories
                                    .length,

                            itemBuilder:
                                (
                                  context,
                                  index,
                                ) {

                              final item =
                                  filteredHistories[
                                      index];

                              final checkIn =
                                  DateTime.tryParse(

                                item.checkInTime
                                    .replaceAll(
                                  " ",
                                  "T",
                                ),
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
                                      const Icon(
                                    Icons.check_circle,
                                  ),

                                  title:
                                      Text(
                                    item
                                        .meetingName,
                                  ),

                                  subtitle:
                                      Column(

                                    crossAxisAlignment:
                                        CrossAxisAlignment
                                            .start,

                                    children: [

                                      Text(
                                        item
                                            .courseName,
                                      ),

                                      Text(

                                        checkIn !=
                                                null

                                            ? "${checkIn.day}/${checkIn.month}/${checkIn.year} "
                                              "${checkIn.hour}:${checkIn.minute}"

                                            : "-",
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
          ),
        ],
      ),
    );
  }
}