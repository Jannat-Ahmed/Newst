import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:newst/widgets/custom_button.dart';

class OnBoardBody extends StatelessWidget {
final String image;
final String title;
final String subTitle;
   const OnBoardBody({super.key,
     required this.image,
     required this.title,
     required this.subTitle,});

  @override
  Widget build(BuildContext context) {
    return  Padding(
      padding: const EdgeInsets.all(5.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children:[
          SizedBox(height: 40,),
          Image(image: AssetImage(image)),
          SizedBox(height:40 ,),
          Text(
            title,
              textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 24,
              fontFamily: 'PTSerif', // Use the family name declared in pubspec.yaml

            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 10),
            child: Text(subTitle,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.black54
            ),),
          ),
        ],
      ),
    );
  }
}
