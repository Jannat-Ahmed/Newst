import 'package:flutter/material.dart';
import 'package:newst/screens/book_mark_screen.dart';
import 'package:newst/screens/search_screen.dart';
import 'package:newst/widgets/home_body.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int currentIndex=0;

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: IndexedStack(index:
      currentIndex,
      children: [
        Navigator(
          onGenerateRoute: (setting) {
            return MaterialPageRoute(builder: (_) => HomeBody());
          },
        ),
        SearchScreen(),
        BookMarkScreen(),
        Center(child: Text("Profile")),
      ],),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: currentIndex,
        type: BottomNavigationBarType.fixed,
        onTap: (index){
          setState(() {
            currentIndex=index;

          });
        },
        selectedItemColor: Color(0xffC53030),
          unselectedItemColor: Color(0xff363636),
          items:[
            BottomNavigationBarItem(icon: Icon(Icons.home),label: "Home"),
            BottomNavigationBarItem(icon: Icon(Icons.search),label: "Search"),
            BottomNavigationBarItem(icon: Icon(Icons.bookmark),label: "Bookmark"),
            BottomNavigationBarItem(icon: Icon(Icons.person),label: "Profile"),
          ],),
    );
  }
}
