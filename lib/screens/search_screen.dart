import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../models/news_model.dart';
import '../service/api_sercives.dart';
import '../widgets/custom_news_card.dart';
import 'details_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {



  final ApiServices apiServices = ApiServices();
  List <NewsModel> result = [];
  void search (String q) async{
    final data =  await  apiServices.searchNews(q: q);
    setState(() {
      result = data;
    });
  }
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 60 , bottom: 16 , left:20  , right: 20),
      child: Column(
        children: [
          TextField(
            onChanged: search ,
            decoration: InputDecoration(
              hintText: "Search  news ...",
              suffixIcon: Icon(Icons.search),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
            ),
          ),
          SizedBox(height: 20),
          Expanded(
            child: ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.symmetric(horizontal: 8),
              itemCount: result.length,
              itemBuilder: (context, index) {
                final news = result[index];
                return CustomNewsCard(
                  news: news,
                  onTap: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => DetailsScreen(news: news),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
