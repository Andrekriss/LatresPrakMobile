import 'dart:convert'; 
import 'package:http/http.dart' as http; 
import '../models/space_data_model.dart'; 
class SpaceController {
  static const String baseUrl = 'https://api.spaceflightnewsapi.net/v4';

  Future<List<SpaceData>> fetchList(String endpoint) async {
    final url = '$baseUrl/$endpoint/';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final Map<String, dynamic> jsonResponse = json.decode(response.body);
        final List<dynamic> results = jsonResponse['results'];

        return results.map((item) => SpaceData.fromJson(item)).toList();
      } else {
        throw Exception('Gagal memuat data. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan koneksi: $e');
    }
  }

  Future<SpaceData> fetchDetail(String endpoint, int id) async {
    final url = '$baseUrl/$endpoint/$id/';

    try {
      final response = await http.get(Uri.parse(url));

      if (response.statusCode == 200) {
        final jsonResponse = json.decode(response.body);
        
        return SpaceData.fromJson(jsonResponse);
      } else {
        throw Exception('Gagal memuat detail. Status: ${response.statusCode}');
      }
    } catch (e) {
      throw Exception('Terjadi kesalahan koneksi: $e');
    }
  }
}