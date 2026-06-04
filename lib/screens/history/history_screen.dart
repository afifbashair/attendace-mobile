import 'package:flutter/material.dart';

import '../../models/attendance_model.dart';
import '../../services/history_service.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({
    super.key,
  });

  @override
  State<HistoryScreen> createState() =>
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

  Future<void> fetchHistory()
      async {

    try {

      final data =
          await HistoryService()
              .getHistory();

      if (!mounted) return;

      setState(() {

        histories = data;

        filteredHistories = data;

        isLoading = false;
      });

    } catch (e) {

      if (!mounted) return;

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

    return Column(

      children: [

        // =====================
        // HEADER
        // =====================

        Container(

          width: double.infinity,

          padding:
              const EdgeInsets.all(
            20,
          ),

          decoration:
              BoxDecoration(

            color:
                Theme.of(context)
                    .primaryColor,

            borderRadius:
                const BorderRadius.only(

              bottomLeft:
                  Radius.circular(
                24,
              ),

              bottomRight:
                  Radius.circular(
                24,
              ),
            ),
          ),

          child: Column(

            crossAxisAlignment:
                CrossAxisAlignment
                    .start,

            children: [

              const Text(

                "Smart Attendance",

                style: TextStyle(

                  color:
                      Colors.white,

                  fontSize: 16,
                ),
              ),

              const SizedBox(
                height: 8,
              ),

              const Text(

                "Riwayat Presensi",

                style: TextStyle(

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

                  horizontal:
                      12,

                  vertical:
                      6,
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

                  "${filteredHistories.length} History",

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

              filled: true,

              fillColor:
                  Colors.grey.shade100,

              prefixIcon:
                  const Icon(
                Icons.search,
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

        Padding(

          padding:
              const EdgeInsets.symmetric(
            horizontal: 16,
          ),

          child: Align(

            alignment:
                Alignment.centerLeft,

            child: Text(
              "Hasil: ${filteredHistories.length}",
            ),
          ),
        ),

        const SizedBox(
          height: 10,
        ),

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

                      : RefreshIndicator(

                          onRefresh:
                              fetchHistory,

                          child:
                              ListView.builder(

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

                                elevation:
                                    4,

                                margin:
                                    const EdgeInsets.symmetric(

                                  horizontal:
                                      16,

                                  vertical:
                                      8,
                                ),

                                shape:
                                    RoundedRectangleBorder(

                                  borderRadius:
                                      BorderRadius.circular(
                                    20,
                                  ),
                                ),

                                child:
                                    Padding(

                                  padding:
                                      const EdgeInsets.all(
                                    16,
                                  ),

                                  child:
                                      Row(

                                    children: [

                                      Container(

                                        width:
                                            60,

                                        height:
                                            60,

                                        decoration:
                                            BoxDecoration(

                                          color:
                                              Colors.green
                                                  .shade100,

                                          borderRadius:
                                              BorderRadius.circular(
                                            16,
                                          ),
                                        ),

                                        child:
                                            const Icon(

                                          Icons
                                              .check_circle,

                                          size:
                                              30,
                                        ),
                                      ),

                                      const SizedBox(
                                        width:
                                            16,
                                      ),

                                      Expanded(

                                        child:
                                            Column(

                                          crossAxisAlignment:
                                              CrossAxisAlignment
                                                  .start,

                                          children: [

                                            Text(

                                              item
                                                  .meetingName,

                                              style:
                                                  const TextStyle(

                                                fontSize:
                                                    18,

                                                fontWeight:
                                                    FontWeight.bold,
                                              ),
                                            ),

                                            const SizedBox(
                                              height:
                                                  6,
                                            ),

                                            Text(

                                              item
                                                  .courseName,

                                              style:
                                                  const TextStyle(

                                                color:
                                                    Colors.grey,
                                              ),
                                            ),

                                            const SizedBox(
                                              height:
                                                  8,
                                            ),

                                            Text(

                                              checkIn !=
                                                      null

                                                  ? "${checkIn.day}/${checkIn.month}/${checkIn.year} "
                                                    "${checkIn.hour.toString().padLeft(2, '0')}:${checkIn.minute.toString().padLeft(2, '0')}"

                                                  : "-",
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
        ),
      ],
    );
  }
}