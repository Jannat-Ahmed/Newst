import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../screens/details_screen.dart';
class CustomTrendingNews extends StatelessWidget {
   CustomTrendingNews({super.key,
     required this.image,
     required this.title,
     required this.source,
     required this.time,
     required this.onTap,
   });

   final String image;
   final String title;
   final String source;
   final String time;
   final void Function()? onTap;




   @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onTap,
      style: ElevatedButton.styleFrom(
        elevation: 0,
        backgroundColor: Colors.transparent,
      ),
      child: Container(
        // margin: EdgeInsets.symmetric(
        //   horizontal: 16,
        //   vertical: 10,
        // ),
        width: 220,
        height: 140,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: Colors.white,width: 1.5),
          image: DecorationImage(
              image: NetworkImage(image),fit: BoxFit.cover),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(

            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text(title,
                overflow: TextOverflow.ellipsis,
                maxLines: 2,
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,

                ),),
              SizedBox(height: 5,),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(source,
                      overflow: TextOverflow.ellipsis,
                      maxLines: 1,
                      style: TextStyle(
                          color: Colors.white),),
                  ),
                  Text(time,
                    overflow: TextOverflow.ellipsis,
                    maxLines: 1,
                    style: TextStyle(
                        color: Colors.white),),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
