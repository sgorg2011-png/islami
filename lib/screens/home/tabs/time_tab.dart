import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:islami/screens/azkar_details/azkar_details_screen.dart';
import 'package:islami/core/app_assets.dart';
import 'package:islami/core/app_colors.dart';
import 'package:hijri/hijri_calendar.dart';

class TimeTab extends StatefulWidget {
  const TimeTab({super.key});

  @override
  State<TimeTab> createState() => _TimeTabState();
}

class _TimeTabState extends State<TimeTab> {
  late Timer timer;
  late DateTime now;
  final Map<String, List<int>> prayerTimes = {
    "Fajr": [4, 4],
    "Dhuhr": [12, 12],
    "ASR": [15, 30],
    "Maghrib": [18, 0],
    "Isha": [19, 30],
  };

  Map<String, dynamic> _allAzkar = {};
  bool _isMuted = true;

  Future<void> _loadAzkarData() async {
    final String response = await rootBundle.loadString(
      'assets/files/azkar/azkar.json',
    );
    final data = json.decode(response);
    if (mounted) {
      setState(() {
        _allAzkar = data;
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _loadAzkarData();
    now = DateTime.now();
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (mounted) {
        setState(() {
          now = DateTime.now();
        });
      }
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  String _formatNumber(int number) => number.toString().padLeft(2, '0');

  String _getDisplayTime(List<int> time) {
    int hour = time[0];
    int displayHour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
    return "${_formatNumber(displayHour)}:${_formatNumber(time[1])}";
  }

  String _getPeriod(List<int> time) {
    return time[0] >= 12 ? "PM" : "AM";
  }

  Map<String, String> _getNextPrayerInfo() {
    DateTime? nextPrayerTime;
    String nextPrayerName = "Fajr";

    for (var entry in prayerTimes.entries) {
      final prayerDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        entry.value[0],
        entry.value[1],
      );

      if (prayerDateTime.isAfter(now)) {
        nextPrayerTime = prayerDateTime;
        nextPrayerName = entry.key;
        break;
      }
    }

    if (nextPrayerTime == null) {
      nextPrayerTime = DateTime(
        now.year,
        now.month,
        now.day + 1,
        prayerTimes["Fajr"]![0],
        prayerTimes["Fajr"]![1],
      );
      nextPrayerName = "Fajr";
    }

    final diff = nextPrayerTime.difference(now);
    return {
      "name": nextPrayerName,
      "time":
          "${_formatNumber(diff.inHours)}:${_formatNumber(diff.inMinutes % 60)}",
    };
  }

  String _getActivePrayer() {
    String active = "Isha";
    for (var entry in prayerTimes.entries) {
      final prayerDateTime = DateTime(
        now.year,
        now.month,
        now.day,
        entry.value[0],
        entry.value[1],
      );
      if (prayerDateTime.isBefore(now)) {
        active = entry.key;
      } else {
        break;
      }
    }
    return active;
  }

  final List<String> _months = [
    "Jan",
    "Feb",
    "Mar",
    "Apr",
    "May",
    "Jun",
    "Jul",
    "Aug",
    "Sep",
    "Oct",
    "Nov",
    "Dec",
  ];

  final List<String> _days = [
    "Monday",
    "Tuesday",
    "Wednesday",
    "Thursday",
    "Friday",
    "Saturday",
    "Sunday",
  ];

  @override
  Widget build(BuildContext context) {
    String currentDayName = _days[now.weekday - 1];
    String currentGregorianDate = "${now.day} ${_months[now.month - 1]},";
    String currentYear = "${now.year}";
    String activePrayer = _getActivePrayer();
    var nextPrayerInfo = _getNextPrayerInfo();

    return SingleChildScrollView(
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 20, bottom: 10),
            child: Image.asset(AppAssets.logo, height: 120),
          ),
          Container(
            margin: const EdgeInsets.symmetric(horizontal: 20),
            width: double.infinity,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Image.asset(
                  AppAssets.prayTimeCard,
                  width: double.infinity,
                  fit: BoxFit.contain,
                ),
                Positioned.fill(
                  child: Column(
                    children: [
                      const SizedBox(height: 18),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            _buildDateSection(
                              currentGregorianDate,
                              currentYear,
                            ),
                            Column(
                              children: [
                                const Text(
                                  "Pray Time",
                                  style: TextStyle(
                                    fontSize: 16,
                                    color: Color(0xFF707070),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  currentDayName,
                                  style: const TextStyle(
                                    fontSize: 22,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                              ],
                            ),
                            _buildDateSection(
                              "${_formatNumber(HijriCalendar.now().hDay)} ${HijriCalendar.now().shortMonthName},",
                              "${HijriCalendar.now().hYear}",
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 25),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10),
                        child: SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          physics: const BouncingScrollPhysics(),
                          child: Row(
                            children: prayerTimes.entries.map((entry) {
                              return _buildPrayerTimeBox(
                                entry.key,
                                _getDisplayTime(entry.value),
                                _getPeriod(entry.value),
                                activePrayer == entry.key,
                              );
                            }).toList(),
                          ),
                        ),
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(35, 0, 35, 20),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              "Next Pray - ${nextPrayerInfo['name']} ${nextPrayerInfo['time']}",
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                                color: Colors.black,
                              ),
                            ),
                            const Spacer(),
                            IconButton(
                              onPressed: () {
                                setState(() {
                                  _isMuted = !_isMuted;
                                });
                              },
                              icon: Icon(
                                _isMuted ? Icons.volume_off : Icons.volume_up,
                                color: Colors.black,
                                size: 24,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(left: 25, top: 20, bottom: 10),
            child: Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Azkar",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ),

          if (_allAzkar.isEmpty)
            const Center(
              child: CircularProgressIndicator(color: AppColors.primaryColor),
            )
          else
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: _allAzkar.keys.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  mainAxisSpacing: 15,
                  crossAxisSpacing: 15,
                  childAspectRatio: 0.75,
                ),
                itemBuilder: (context, index) {
                  String key = _allAzkar.keys.elementAt(index);
                  String img =
                      AppAssets.azkarListImages[index %
                          AppAssets.azkarListImages.length];

                  return GestureDetector(
                    onTap: () {
                      Navigator.pushNamed(
                        context,
                        AzkarDetailsScreen.routeName,
                        arguments: {'title': key, 'data': _allAzkar[key]},
                      );
                    },
                    child: _buildAzkarCard(key, img),
                  );
                },
              ),
            ),
          const SizedBox(height: 30),
        ],
      ),
    );
  }

  Widget _buildSmallAzkarCard(String imagePath) {
    return Container(
      width: 100,
      margin: const EdgeInsets.only(right: 15),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(15),
        border: Border.all(color: AppColors.primaryColor, width: 1.5),
      ),
      child: Image.asset(imagePath, fit: BoxFit.contain),
    );
  }

  Widget _buildDateSection(String top, String bottom) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(top, style: const TextStyle(fontSize: 16, color: Colors.white)),
        Text(bottom, style: const TextStyle(fontSize: 14, color: Colors.white)),
      ],
    );
  }

  Widget _buildPrayerTimeBox(
    String name,
    String time,
    String period,
    bool isActive,
  ) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3),
      padding: EdgeInsets.symmetric(
        horizontal: isActive ? 14 : 8,
        vertical: isActive ? 14 : 10,
      ),
      width: isActive ? 90 : 75,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),
        gradient: LinearGradient(
          colors: [
            const Color(0xFF202020).withOpacity(0.9),
            const Color(0xFF505050).withOpacity(0.7),
          ],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            name,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            time,
            style: TextStyle(
              color: Colors.white,
              fontSize: isActive ? 22 : 17,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            period,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAzkarCard(String title, String imagePath) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.black.withOpacity(0.6),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primaryColor, width: 1.5),
      ),
      child: Column(
        children: [
          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
              child: Image.asset(imagePath, fit: BoxFit.contain),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 12),
            child: Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
