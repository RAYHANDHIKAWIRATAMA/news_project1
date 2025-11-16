import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/news_response_model.dart';

class NewsApiService {
  static const String apiKey = "96e8310285e545deb3408c6fe656fb87";
  static const String baseUrl = "https://newsapi.org/v2";

  // ------------------------
  // Top Headlines
  // ------------------------
  static Future<NewsResponse> fetchTopHeadlines({String country = 'us'}) async {
    final url = Uri.parse("$baseUrl/top-headlines?country=$country&apiKey=$apiKey");

    try {
      final resp = await http.get(url);

      if (resp.statusCode == 200) {
        return NewsResponse.fromJson(jsonDecode(resp.body));
      } else {
        return NewsResponse.withError("Status: ${resp.statusCode}");
      }
    } catch (e) {
      return NewsResponse.withError(e.toString());
    }
  }

  // ------------------------
  // Search News
  // ------------------------
  static Future<NewsResponse> searchNews(String query) async {
    final url = Uri.parse("$baseUrl/everything?q=$query&apiKey=$apiKey");

    try {
      final resp = await http.get(url);

      if (resp.statusCode == 200) {
        return NewsResponse.fromJson(jsonDecode(resp.body));
      } else {
        return NewsResponse.withError("Status: ${resp.statusCode}");
      }
    } catch (e) {
      return NewsResponse.withError(e.toString());
    }
  }

  // ------------------------
  // Category Filter
  // ------------------------
  static Future<NewsResponse> getNewsByCategory(String category) async {
    final url = Uri.parse(
      "$baseUrl/top-headlines?country=us&category=$category&apiKey=$apiKey",
    );

    try {
      final resp = await http.get(url);

      if (resp.statusCode == 200) {
        return NewsResponse.fromJson(jsonDecode(resp.body));
      } else {
        return NewsResponse.withError("Status: ${resp.statusCode}");
      }
    } catch (e) {
      return NewsResponse.withError(e.toString());
    }
  }
}
