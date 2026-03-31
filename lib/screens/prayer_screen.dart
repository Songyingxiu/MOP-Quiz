import 'package:flutter/material.dart';
import '../services/api_service.dart';

class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key});

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen> {
  Future<Map<String, dynamic>> fetchPrayerTimes() async {
    // Calling the EQuran API via our service
    return await ApiService.getPrayerSchedule("Jawa Barat", "Kab. Bekasi");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF121212),
      appBar: AppBar(
        title: const Text(
          "TIMETABLE", // Edgy editorial title
          style: TextStyle(
            color: Colors.white,
            letterSpacing: 4.0,
            fontWeight: FontWeight.w900,
          ),
        ),
        backgroundColor: Colors.transparent,
        elevation: 0,
        centerTitle: false,
      ),
      body: FutureBuilder<Map<String, dynamic>>(
        future: fetchPrayerTimes(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(color: Color(0xFF8B0000)),
            );
          } else if (snapshot.hasError) {
            return Center(
              child: Text(
                'Error: ${snapshot.error}',
                style: const TextStyle(color: Colors.white),
              ),
            );
          } else if (snapshot.hasData) {
            // Extracting data exactly as the EQuran documentation specifies
            var schedule = snapshot.data!['data']['jadwal'][0];
            // Dynamically grabbing the location from the API response
            String location = snapshot.data!['data']['lokasi'] ?? "KAB. BEKASI";

            return SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Editorial Header Block
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: const Color(0xFF1A1A1A),
                      border: Border.all(
                        color: const Color(0xFF2C2C2C),
                        width: 1.5,
                      ),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "祈りの時間", // "Prayer Time" in Japanese for the anime aesthetic
                          style: TextStyle(
                            color: Color(0xFF8B0000),
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 2.0,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          location.toUpperCase(),
                          style: const TextStyle(
                            fontSize: 28,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                            letterSpacing: 2.0,
                          ),
                        ),
                        const SizedBox(height: 10),
                        // Dashed divider line
                        Row(
                          children: List.generate(
                            30,
                            (index) => Expanded(
                              child: Container(
                                color: index % 2 == 0
                                    ? Colors.grey.shade700
                                    : Colors.transparent,
                                height: 1.5,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 15),
                        Row(
                          children: [
                            const Icon(
                              Icons.calendar_today,
                              color: Colors.grey,
                              size: 16,
                            ),
                            const SizedBox(width: 8),
                            Text(
                              schedule['tanggal_lengkap'].toUpperCase(),
                              style: TextStyle(
                                fontSize: 13,
                                color: Colors.grey.shade400,
                                letterSpacing: 1.5,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),

                  // The Setlist (Prayer Times)
                  _buildPrayerCard(
                    "SUBUH",
                    schedule['subuh'],
                    Icons.nights_stay,
                  ),
                  _buildPrayerCard(
                    "DZUHUR",
                    schedule['dzuhur'],
                    Icons.wb_sunny,
                  ),
                  _buildPrayerCard("ASHAR", schedule['ashar'], Icons.cloud),
                  _buildPrayerCard(
                    "MAGHRIB",
                    schedule['maghrib'],
                    Icons.wb_twilight,
                  ),
                  _buildPrayerCard(
                    "ISYA",
                    schedule['isya'],
                    Icons.nightlight_round,
                  ),
                ],
              ),
            );
          }
          return const Center(
            child: Text('No data found', style: TextStyle(color: Colors.white)),
          );
        },
      ),
    );
  }

  // A completely restyled, brutalist schedule row
  Widget _buildPrayerCard(String name, String time, IconData icon) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
      decoration: const BoxDecoration(
        color: Color(0xFF1A1A1A), // Slightly lighter than the background
        border: Border(
          left: BorderSide(
            color: Color(0xFF8B0000),
            width: 5,
          ), // Thick blood-red accent wall
          top: BorderSide(color: Color(0xFF2C2C2C), width: 1),
          right: BorderSide(color: Color(0xFF2C2C2C), width: 1),
          bottom: BorderSide(color: Color(0xFF2C2C2C), width: 1),
        ),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey.shade600, size: 26),
          const SizedBox(width: 20),
          Text(
            name,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 18,
              color: Colors.white,
              letterSpacing: 3.0,
            ),
          ),
          const Spacer(),
          Text(
            time,
            style: const TextStyle(
              fontWeight: FontWeight.w900,
              fontSize: 24, // Massive time text
              color: Color(0xFF8B0000), // Blood red text
              letterSpacing: 1.5,
            ),
          ),
        ],
      ),
    );
  }
}
