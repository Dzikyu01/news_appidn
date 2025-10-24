import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:news_app/models/news_response.dart';
import 'package:news_app/utils/constants.dart';

class NewsService {
  static const String _baseUrl = Constants.baseUrl;
  static final String _apiKey = Constants.apiKey;

  Future<NewsResponse> getTopHeadlines({
    String country = Constants.defaultCountry,
    String? category,
    int page = 1,
    int pageSize = 20,
  }) async {
    int retryCount = 0;
    const maxRetries = 3;
    const retryDelay = Duration(seconds: 2);

    while (retryCount < maxRetries) {
      try {
        final Map<String, String> queryParams = {
          'apiKey': _apiKey,
          'country': country,
          'page': page.toString(),
          'pageSize': pageSize.toString(),
        };

        if (category != null && category.isNotEmpty) {
          queryParams['category'] = category;
        }

        final uri = Uri.parse(
          '$_baseUrl${Constants.topHeadlines}',
        ).replace(queryParameters: queryParams);

        // Add delay between requests to avoid rate limiting
        if (retryCount > 0) {
          await Future.delayed(retryDelay);
        }

        final response = await http.get(uri);

        if (response.statusCode == 200) {
          final jsonData = json.decode(response.body);
          return NewsResponse.fromJson(jsonData);
        } else if (response.statusCode == 429) {
          // Rate limit hit - wait and retry
          retryCount++;
          if (retryCount < maxRetries) {
            await Future.delayed(retryDelay * (retryCount + 1));
            continue;
          }
          throw Exception('Rate limit exceeded. Please try again later.');
        } else {
          throw Exception('Failed to load news: ${response.statusCode}');
        }
      } catch (e) {
        retryCount++;
        if (retryCount < maxRetries && (e.toString().contains('429') || e.toString().contains('Network'))) {
          await Future.delayed(retryDelay * (retryCount + 1));
          continue;
        }
        throw Exception('Network error: $e');
      }
    }
    throw Exception('Failed to load news after $maxRetries retries');
  }

  Future<NewsResponse> searchNews({
    required String query,
    int page = 1,
    int pageSize = 20,
    String? sortBy,
  }) async {
    int retryCount = 0;
    const maxRetries = 3;
    const retryDelay = Duration(seconds: 2);

    while (retryCount < maxRetries) {
      try {
        final Map<String, String> queryParams = {
          'apiKey': _apiKey,
          'q': query,
          'page': page.toString(),
          'pageSize': pageSize.toString(),
        };

        if (sortBy != null && sortBy.isNotEmpty) {
          queryParams['sortBy'] = sortBy;
        }

        final uri = Uri.parse(
          '$_baseUrl${Constants.everything}',
        ).replace(queryParameters: queryParams);

        // Add delay between requests to avoid rate limiting
        if (retryCount > 0) {
          await Future.delayed(retryDelay);
        }

        final response = await http.get(uri);

        if (response.statusCode == 200) {
          final jsonData = json.decode(response.body);
          return NewsResponse.fromJson(jsonData);
        } else if (response.statusCode == 429) {
          // Rate limit hit - wait and retry
          retryCount++;
          if (retryCount < maxRetries) {
            await Future.delayed(retryDelay * (retryCount + 1));
            continue;
          }
          throw Exception('Rate limit exceeded. Please try again later.');
        } else {
          throw Exception('Failed to search news: ${response.statusCode}');
        }
      } catch (e) {
        retryCount++;
        if (retryCount < maxRetries && (e.toString().contains('429') || e.toString().contains('Network'))) {
          await Future.delayed(retryDelay * (retryCount + 1));
          continue;
        }
        throw Exception('Network error: $e');
      }
    }
    throw Exception('Failed to search news after $maxRetries retries');
  }
}
