import 'dart:convert';
import 'package:http/http.dart' as http;
import 'movie_model.dart';

class ApiService {
  static const String url =
      "https://api.sampleapis.com/movies/horror";

  static Future<List<Movie>> getMovies() async {
    final response = await http.get(Uri.parse(url));

    if (response.statusCode == 200) {
      List data = json.decode(response.body);

      return data.map((e) => Movie.fromJson(e)).toList();
    } else {
      throw Exception("Gagal mengambil data");
    }
  }
}