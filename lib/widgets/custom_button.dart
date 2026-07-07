import 'package:flutter/material.dart';
class CustomButton extends StatelessWidget {
  const CustomButton({
     super.key,
     this.onPressed,
     required this.text});

   final void Function()? onPressed;
   final String text;

  @override
  Widget build(BuildContext context) {
    return  Container(
      height: 60,
      width: double.infinity,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 5),
        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xffC53030),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(0),
            ),
          ),
          child: Text(
            text,
            style: TextStyle(
              fontSize: 22,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }
}
