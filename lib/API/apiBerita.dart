import 'dart:convert';
import 'package:tugas4/Model/modelBerita.dart';
import 'package:http/http.dart' as http;

class APIservice {
  Future<List<Berita>> fetcBerita() async {
    try {
      final url = Uri.parse(
        'https://newsapi.org/v2/everything?domains=wsj.com&apiKey=282bfa2366ef48a6986c35b6c2d56dc7',
      );
      final respon = await http.get(url);

      if (respon.statusCode == 200) {
        final Map<String, dynamic> json = jsonDecode(respon.body);
        final List<dynamic> beritaJson = json['articles'];
        return beritaJson.map((json) => Berita.fromJson(json)).toList();
      } else {
        throw Exception("API tidak terhubung");
      }
    } catch (e) {
      throw Exception("Gagal konek ke API");
    }
  }
}