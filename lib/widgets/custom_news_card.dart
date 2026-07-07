import 'package:flutter/material.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:newst/models/news_model.dart';
import 'package:newst/service/hive_services.dart';
class CustomNewsCard extends StatelessWidget {
  final NewsModel news;
  final void Function()? onTap;

  const CustomNewsCard({super.key,
  required this.news,
  this.onTap});



  @override
  Widget build(BuildContext context) {
    final box=BookmarkService.box;
    return  ListTile(
      onTap: onTap,
      leading: Container(
        height: 90,
        width: 110,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(3),
          image: DecorationImage(
              image: NetworkImage(news.image),
              fit: BoxFit.cover),
        ),
      ),
      title: Text(
        news.title,
      maxLines: 2,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        fontSize: 14,
        fontWeight: FontWeight.w600,
      ),
      ),
      subtitle: Text(
        news.source,
      style: TextStyle(
        fontSize: 12,
      ),
      ),
      trailing: ValueListenableBuilder(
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
    );
  }
}
