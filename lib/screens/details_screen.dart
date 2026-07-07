import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:newst/models/news_model.dart';

import '../service/hive_services.dart';

class DetailsScreen extends StatelessWidget {
  final box=BookmarkService.box;
  final NewsModel news;
   DetailsScreen({super.key,required this.news});

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        leading: IconButton(
            onPressed: (){
              Navigator.pop(context);
            },
            icon: Icon(Icons.arrow_back_ios)
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Image.network(
              news.image,
              width: double.infinity,
              fit: BoxFit.cover,
              height: 400,
            ),
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text(
                    news.title,
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Source: ${news.source}",
                          overflow: TextOverflow.ellipsis,
                          maxLines: 1,
                        ),
                      ),
                      SizedBox(width: 10,),
                      Text(
                        "Published at: ${news.publishAt.split("T")[1].split("Z")[0]}",
                        overflow: TextOverflow.ellipsis,
                        maxLines: 1,
                      ),
                     // Spacer(),
                       ValueListenableBuilder(
                          valueListenable: box.listenable(),
                          builder: (context, Box<NewsModel>box, _) {
                            final bool isBookMark=BookmarkService.isBookmarked(news.title);
                            return IconButton(onPressed: (){
                              BookmarkService.toggleBookmark(news);
                            },
                                icon: Icon(
                                  isBookMark? Icons.bookmark:Icons.bookmark_border_outlined,
                                  color: isBookMark?Colors.red:Colors.grey,
                                ));
                          }
                      ),
                    ],
                  ),
                  Text(news.Content,
                  style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),),
                  Text(news.description,style: TextStyle(fontSize: 16,fontWeight: FontWeight.w500),)
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
