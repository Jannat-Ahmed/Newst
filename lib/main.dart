import 'package:flutter/material.dart';
import 'package:hive/hive.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:newst/models/news_model.dart';
import 'package:newst/screens/details_screen.dart';
import 'package:newst/screens/home_page.dart';
import 'package:newst/screens/on_board_screen.dart';
import 'package:dio/dio.dart';
import 'package:newst/screens/splash_screen.dart';
void main() async{
  WidgetsFlutterBinding.ensureInitialized();
  await Hive.initFlutter();
  Hive.registerAdapter(NewsModelAdapter());
  await Hive.openBox<NewsModel>("BookMarks");
  runApp(Newst());
}
class Newst extends StatelessWidget {
  const Newst({super.key});

  @override
  Widget build(BuildContext context) {
    return  MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'PTSerif', // Use the family name declared in pubspec.yaml
      ),
      title: "Newst",
      home: OnBoardScreen(),
    );
  }
}

