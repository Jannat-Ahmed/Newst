import 'package:flutter/material.dart';
import 'package:newst/models/news_model.dart';
import 'package:newst/screens/category_screen.dart';
import 'package:newst/screens/details_screen.dart';
import 'package:newst/service/api_sercives.dart';
import 'package:newst/widgets/custom_news_card.dart';
import 'package:newst/widgets/custom_trending_news.dart';

class HomeBody extends StatefulWidget {
   HomeBody({super.key});

  @override
  State<HomeBody> createState() => _HomeBodyState();
}

class _HomeBodyState extends State<HomeBody> {
  List<String>categories=[
    "general",
    "world",
    "nation",
    "business",
    "technology",
    "health",
    "science",
    "science",
    "sports",
    "sports",
    "entertainer",
  ];

  final ApiServices apiServices=ApiServices();
  late Future<List<NewsModel>> news;
  int selectedCategory=0;

  @override
  void initState() {
    news = apiServices.getTopHeadlines(
      category: "general"
    );
    super.initState();
  }
  void changeCategory(int index){
    setState(() {
      selectedCategory=index;
      news = apiServices.getTopHeadlines(category: categories[index]);
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: FutureBuilder(
          future: news,
          builder: (context,snapshot){
            if(snapshot.connectionState==ConnectionState.waiting){
              return Center(child: CircularProgressIndicator(),);
            }
            if (snapshot.hasError){
              return Center(child: Text("Can NOT load data!"),);
            }
            final newsList=snapshot.data!;
            return Column(
              children: [
                 Stack( // بيحط تشيلدرن فوق بعض
                      clipBehavior: Clip.none, // عشان ميقصش الحاجة
                      children:[
                        Container(
                          width: double.infinity,
                          height: 250,
                          decoration: BoxDecoration(
                            image: DecorationImage(
                                image:AssetImage("assets/images/headPic.png"),
                                fit: BoxFit.cover),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image(image: AssetImage("assets/images/logo2.png")),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text("Trending News",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 16,
                                        fontWeight: FontWeight.w700,
                                      ),
                                    ),
                                    Text("View all",
                                      style: TextStyle(
                                        color: Colors.white,
                                        decoration: TextDecoration.underline,
                                        decorationColor: Colors.white,
                                        fontSize: 14,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          bottom: -60,
                          left: 0,
                          right: 0,
                          child:SizedBox(
                            height: 150,
                            child: ListView.builder(
                              //shrinkWrap: true,
                              itemCount:  newsList.length,
                              scrollDirection: Axis.horizontal,
                              // padding: EdgeInsets.symmetric(
                              //  // horizontal: 2,
                              // ),
                              itemBuilder: (context,index){
                                final news=newsList[index];
                                return CustomTrendingNews(
                                    image:news.image ,
                                    title: news.title,
                                    source: news.source,
                                    time: news.publishAt.split("T")[1].split("Z")[0],
                                  onTap: () {
                                    Navigator.of(context).push(
                                        MaterialPageRoute(builder: (context)=>DetailsScreen(news:news))
                                    );
                                  }

                                );
                              },),
                          ),
                        ),
                      ]),
                SizedBox(height: 50,),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text("Categories",
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),),
                      TextButton(
                          onPressed: (){
                            Navigator.of(context).push(MaterialPageRoute(builder:
                                (context)=>CategoryScreen(title: categories[selectedCategory], newList: newsList)),);
                          },
                          child: Text("View all",
                            style: TextStyle(
                              decoration: TextDecoration.underline,
                              color: Colors.black,
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          )),
                    ],
                  ),
                ),
                SizedBox(
                  height: 40,
                  child: ListView.separated(
                    padding: EdgeInsets.symmetric(horizontal: 10),
                    separatorBuilder: (context,index)=> SizedBox(width:10 ,),
                    shrinkWrap: true,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (context,index){
                      return GestureDetector(
                        onTap: (){
                          changeCategory(index);
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 8),
                          child: Text(
                            categories[index],
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                              color: selectedCategory==index?Color(0xFFC53030):Colors.black,
                              decoration:selectedCategory==index? TextDecoration.underline :null,
                              decorationColor: selectedCategory==index ? Color(0xFFC53030):null,
                            ),),
                        ),
                      );
                    },
                    itemCount: 15,),
                ),
                ListView.builder(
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

              ]);
          }),
    );
  }
}
