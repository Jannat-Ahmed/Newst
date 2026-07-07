import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:newst/models/news_model.dart';
import 'package:newst/service/hive_services.dart';

import '../widgets/custom_news_card.dart';
import '../widgets/custom_trending_news.dart';
import 'details_screen.dart';

class BookMarkScreen extends StatelessWidget {
  const BookMarkScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final box=BookmarkService.box;
    return  ValueListenableBuilder(
      valueListenable: box.listenable(),
      builder: (context, Box<NewsModel>box,_){
        final newsList=box.values.toList();
        return box.isEmpty? Center(
          child: Text("No Bookmarks ..."),
        ):Padding(
          padding: const EdgeInsets.symmetric(vertical: 60),
          child: ListView.builder(
            itemCount: newsList.length,
            shrinkWrap: true,
            scrollDirection: Axis.vertical,
            physics: NeverScrollableScrollPhysics(),
            padding: EdgeInsets.symmetric(horizontal: 8),
            itemBuilder:(context,index){
              final  news=newsList[index];
              return CustomNewsCard(
                news: news,
                onTap: (){
                  Navigator.of(context).push(
                      MaterialPageRoute(builder: (context)=>DetailsScreen(news:news),)
                  );
                },
              );
            },),
        );
      }
    );
  }
}
