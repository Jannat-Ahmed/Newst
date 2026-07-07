import 'package:flutter/material.dart';
import 'package:newst/models/news_model.dart';

import '../widgets/custom_news_card.dart';
import 'details_screen.dart';
class CategoryScreen extends StatelessWidget {
  final String title;
  final List<NewsModel> newList;
  const CategoryScreen({super.key,
  required this.title,
  required this.newList});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        shape: OutlineInputBorder(borderSide: BorderSide(width: 2,color: Colors.black12)),
        leading: IconButton(onPressed: (){
          Navigator.pop(context);
        }, 
            icon: Icon(Icons.arrow_back_ios)),
        centerTitle: true,
        title: Text(title,style: TextStyle(fontSize: 20,fontWeight: FontWeight.w700),),
      ),
      body: SingleChildScrollView(
        child: ListView.builder(
          itemCount: newList.length,
          shrinkWrap: true,
          scrollDirection: Axis.vertical,
          physics: NeverScrollableScrollPhysics(),
          padding: EdgeInsets.symmetric(horizontal: 8),
          itemBuilder:(context,index){
            final news=newList[index];
            return CustomNewsCard(
              news: news,
              onTap: (){
                Navigator.of(context).push(
                    MaterialPageRoute(builder: (context)=>DetailsScreen(news:news),)
                );
              },
            );
          },),
      ),
    );
  }
}
