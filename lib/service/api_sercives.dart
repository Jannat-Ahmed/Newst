import 'package:dio/dio.dart';
import 'package:newst/models/news_model.dart';

class ApiServices{
  final dio=Dio();
  static const String baseUrl="https://gnews.io/api/v4/";
 static const String apiKey="6772176c0041a6e463a920550a0d5f3b";

  ApiServices(){
    dio.options=BaseOptions(
      receiveTimeout: Duration(milliseconds: 1000),
      connectTimeout: Duration(milliseconds: 1000),
    );
  }

  Future<List <NewsModel>> getTopHeadlines({
    String category ="general",
    String lan = "en",
    String country = "us",
    //String max = "10"
    }) async{
    try {
      final response=await dio.get(
      "$baseUrl/top-headlines",
          queryParameters:
        {
        "category":category,
        "lang": lan,
        "country": country,
        //"max": max,
        "apikey":apiKey,
        }
      );
      List news=response.data["articles"];
      return news.map((e)=>NewsModel.fromJson(e)).toList();
    }  catch (e) {
    throw Exception("Failed to load data");
    }
  }
  Future<List<NewsModel>> searchNews({
    required String q ,
  }) async {
    try {
      final response = await dio.get(
        "$baseUrl/search",
        queryParameters: {
          "q": q,
          "lang": "en",
          "country":"us",
          "apikey": apiKey,
        },
      );
      List news = response.data["articles"];
      return news.map((e) => NewsModel.fromJson(e)).toList();
    } catch (e) {
      throw Exception("Failed to load data");
    }
  }
}

