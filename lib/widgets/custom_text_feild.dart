import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class CustomTextFeild extends StatefulWidget {
   CustomTextFeild({
     super.key,
   required this.controller,
     required this.hintText,
     this.onChange,
     required this.icon,
      this.isPassword=false,
     this.siffixIcon,
     this.suffixOnPress,
     
   });
  final TextEditingController controller;
  final String hintText;
  final IconData icon;
  final bool isPassword;
  final IconData? siffixIcon;
  final void Function(String) ? onChange;
  final void Function()? suffixOnPress;
  @override
  State<CustomTextFeild> createState() => _CustomTextFeildState();
}

class _CustomTextFeildState extends State<CustomTextFeild> {
 bool isVisible=false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: TextFormField(
        controller:widget.controller,
        obscureText: widget.isPassword? !isVisible : false,
        onChanged: widget.onChange,
        validator: (value){
          if(value==null || value.isEmpty){
            return "${widget.hintText} is required";
          } return null;
        },
        style: TextStyle(
            fontSize: 14,
            color: Color(0xff141414)

        ),
        decoration: InputDecoration(
          suffixIcon: widget.isPassword? IconButton(
              onPressed: (){
                setState(() {
                  isVisible= !isVisible;
                });
              },
              icon:
              Icon(
                isVisible ? Icons.visibility : Icons.visibility_off,color: Colors.grey,
              ),
          ):IconButton(onPressed: widget.suffixOnPress,
              icon: Icon(widget.siffixIcon),
          color: Colors.grey,),
          filled: true,
          fillColor: Colors.white,
          hintText: widget.hintText,
          prefixIcon: Icon(widget.icon),
          prefixIconColor: Colors.grey,

          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(0),
            borderSide: BorderSide.none,
          ),

        ),

      ),
    );
  }
}
