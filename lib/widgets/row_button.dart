import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart' show StatelessWidget, Row, BuildContext, Widget, MainAxisAlignment, Text, TextButton, MaterialPageRoute;

class RowButton extends StatelessWidget {
  const RowButton({super.key,
    required this.text,
    required this.textButton,
    required this.screenName
    });
final String text;
final String textButton;
final Widget screenName;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(text,style: TextStyle(fontSize: 18),),
        TextButton(onPressed: (){
          Navigator.of(context).pushReplacement(
            MaterialPageRoute(builder: (context)=>screenName),
          );
        }, child: Text(textButton,
          style: TextStyle(
              fontSize: 20,
            color: Color(0xffC53030),
          ),)),
      ],
    );
  }
}
