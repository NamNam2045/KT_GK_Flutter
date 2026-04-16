import 'dart:convert';
import 'dart:io';

import 'package:http/http.dart' as http;

import '../models/article.dart';

class NewsService {
  static const String _baseUrl = 'https://jsonplaceholder.typicode.com/posts';

  Future<List<Article>> fetchArticles() async {
    try {
      final response = await http
          .get(Uri.parse(_baseUrl))
          .timeout(const Duration(seconds: 15));

      if (response.statusCode == 200) {
        final List<dynamic> data = jsonDecode(response.body) as List<dynamic>;
        return data
            .take(30)
            .map((item) => Article.fromJson(item as Map<String, dynamic>))
            .toList();
      }

      throw HttpException('API trả về mã lỗi: ${response.statusCode}');
    } on SocketException {
      throw const SocketException('Không có kết nối mạng.');
    } on HttpException {
      rethrow;
    } catch (_) {
      throw Exception('Không thể tải dữ liệu tin tức. Vui lòng thử lại.');
    }
  }
}
