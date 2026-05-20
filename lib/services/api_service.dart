import 'dart:convert';
import 'package:http/http.dart' as http;
import '../core_utils.dart';
import '../models/show_model.dart';

class ApiService {
  static Future<List<ShowModel>> fetchShows() async {
    final response = await http.get(Uri.parse(ApiEndpoints.shows));
    if (response.statusCode == 200) {
      List<dynamic> body = json.decode(response.body);
      return body.map((dynamic item) => ShowModel.fromJson(item)).toList();
    }
    throw Exception('Gagal memuat daftar show');
  }

  static Future<ShowModel> fetchShowDetails(int id) async {
    final response = await http.get(Uri.parse('${ApiEndpoints.shows}/$id'));
    if (response.statusCode == 200) {
      return ShowModel.fromJson(json.decode(response.body));
    }
    throw Exception('Gagal memuat detail show');
  }
}