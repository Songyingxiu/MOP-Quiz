import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/content.dart';

class ApiService {
  static const String backendUrl = "http://localhost:8076/api";

  // 1. Fetch Portfolio Contents
  static Future<List<Content>> getPortfolioContents() async {
    try {
      final response = await http.get(Uri.parse("$backendUrl/portfolio"));
      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        List data = jsonResponse['data'] ?? [];
        return data.map((e) => Content.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load portfolio contents');
      }
    } catch (e) {
      return [
        Content(
          id: 1,
          title: "E-Commerce App UI",
          subtitle: "Flutter UI/UX Design",
          imageUrl:
              "https://images.unsplash.com/photo-1512941937669-90a1b58e7e9c?auto=format&fit=crop&w=800&q=80",
        ),
        Content(
          id: 2,
          title: "Smart Home Dashboard",
          subtitle: "IoT Integration App",
          imageUrl:
              "https://images.unsplash.com/photo-1558002038-1055907df827?auto=format&fit=crop&w=800&q=80",
        ),
        Content(
          id: 3,
          title: "Health Tracker",
          subtitle: "State Management & APIs",
          imageUrl:
              "https://images.unsplash.com/photo-1434493789847-2f02dc6ca35d?auto=format&fit=crop&w=800&q=80",
        ),
      ];
    }
  }

  // --------------------------------------------------------
  // 2. Fetch Prayer Schedule (EQURAN API)
  // --------------------------------------------------------
  static Future<Map<String, dynamic>> getPrayerSchedule(
    String province,
    String city,
  ) async {
    // THE FIX: Using the actual API endpoint, not the documentation webpage!
    final url = Uri.parse('https://equran.id/api/v2/shalat');

    try {
      final response = await http.post(
        url,
        headers: {
          "Content-Type": "application/json",
          "Accept": "application/json",
        },
        body: jsonEncode({"provinsi": province, "kabkota": city}),
      );

      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      } else {
        throw Exception(
          'Status: ${response.statusCode} | Server says: ${response.body}',
        );
      }
    } catch (e) {
      throw Exception('Network Error: $e');
    }
  }
}
