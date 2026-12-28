import 'dart:convert';
import 'package:api/api/api_constant.dart';
import 'package:api/api/api_endpoints.dart';
import 'package:api/model/news/News_response.dart';
import 'package:api/model/source/Source_response.dart';
import 'package:http/http.dart' as http;

class ApiManager {
  static Future<SourceResponse> getSources({required String categoryId}) async {
    Uri url = Uri.https(ApiConstant.baseUrl, ApiEndpoints.sourceApi, {
      'apiKey': ApiConstant.apiKey,
      'category': categoryId,
    });
    var response = await http.get(url);
    return SourceResponse.fromJson(jsonDecode(response.body));
  }

  static Future<NewsResponse> getNewsBySourceId({
    required String sourcesId,
    String query = '',
    int page = 1,
    int pageSize = 10,
  }) async {
    Uri url = Uri.https(ApiConstant.baseUrl, ApiEndpoints.newsApi, {
      'apiKey': ApiConstant.apiKey,
      'sources': sourcesId,
      if (query.isNotEmpty) 'q': query,
      'page': '$page',
      'pageSize': '$pageSize',
    });
    var response = await http.get(url);
    return NewsResponse.fromJson(jsonDecode(response.body));
  }
}