import 'package:flutter/material.dart';
import 'package:newst/screens/home_page.dart';
import 'package:newst/widgets/on_board_body.dart';
import 'package:newst/widgets/custom_button.dart';
class OnBoardScreen extends StatefulWidget {
  const OnBoardScreen({super.key});

  @override
  State<OnBoardScreen> createState() => _OnBoardScreenState();
}

class _OnBoardScreenState extends State<OnBoardScreen> {
  int currentIndex=0;
  final pageController=PageController();
  void nextPage(){
    if(currentIndex<2){
      pageController.nextPage(duration: Duration(milliseconds: 300),
          curve: Curves.easeInSine  );
    }
    else{
      Navigator.pushReplacement(context, 
      MaterialPageRoute(builder: (context) =>HomePage(),));
    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 50),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(onPressed: (){
                    Navigator.pushReplacement(context,
                        MaterialPageRoute(builder: (context)=>HomePage()));
                  },
                      child: Text("skip",
                      style: TextStyle(
                        color: Color(0xffC53030),
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                      ),))
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged:(index){
                  setState(() {
                    currentIndex=index;
                  }
                  );
                } ,
                children: [
                  OnBoardBody(image: "assets/images/slide1.png",
                      title: "Trending News ",
                      subTitle: "Stay in the loop with the biggest breaking stories in a stunning visual slider. Just swipe to explore what’s trending right now!"),

                  OnBoardBody(image: "assets/images/slide2.png",
                      title: "Pick What You Love",
                      subTitle: "No more endless scrolling! Tap into your favorite topics like Tech, Politics, or Sports and get personalized news in seconds"),

                  OnBoardBody(image: "assets/images/slide3.png",
                      title: "Save It. Read It Later. Stay Smart.",
                      subTitle: "Found something interesting? Tap the bookmark and come back to it anytime. Never lose a great read again!"),
                ],
              ),
            ),
            SizedBox(height: 30,),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(3, (index)=>Container(
                margin: EdgeInsets.symmetric(horizontal: 5),
                height: 8,
                width: currentIndex==index?18:8,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                    color: currentIndex==index?Color(0xffC53030):Color(0xffD3D3D3) ),
              )),
            ),
            SizedBox(height: 20,),
            CustomButton(text: currentIndex==2?"Get Started":"Next",onPressed: nextPage,),
            SizedBox(height: 20,),
          ],

        ),
      ),
    );
  }
}
