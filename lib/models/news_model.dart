import 'package:hive/hive.dart';
part 'news_model.g.dart';
@HiveType(typeId: 0)
class NewsModel extends HiveObject{
  @HiveField(0) String title;
  @HiveField(1) String Content;
  @HiveField(2) String image;
  @HiveField(3) String source;
  @HiveField(4) String publishAt;
  @HiveField(5) String description;

  NewsModel({
    required this.title,
    required this.Content,
    required this.image,
    required this.source,
    required this.publishAt,
    required this.description

});

  factory NewsModel.fromJson(Map<String,dynamic> json){
    return NewsModel(
        title: json["title"]??"",
        Content: json["content"]??"",
        image: json["image"]??"",
        source: json["source"]["name"],
        publishAt: json["publishedAt"],
      description: json["description"]??"",
    );
  }
}