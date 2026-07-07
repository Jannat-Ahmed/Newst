import 'package:flutter/material.dart';
import 'package:newst/models/catch_repo.dart';
import 'package:newst/models/user_model.dart';
import 'package:newst/screens/on_board_screen.dart';
import 'package:newst/screens/sign_up.dart';
import 'package:newst/widgets/custom_button.dart';
import 'package:newst/widgets/row_button.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../widgets/custom_text_feild.dart';


class Login extends StatelessWidget {
   Login({super.key});
final TextEditingController emailController=TextEditingController();
final TextEditingController passController=TextEditingController();
final GlobalKey<FormState> formKey=GlobalKey();
  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body:Form(
        key: formKey,
        child: Container(
          height: double.infinity,
          width: double.infinity,
          decoration: BoxDecoration(
              image: DecorationImage(
              image: AssetImage("assets/images/background.jpeg"),
                  fit:BoxFit.cover),
          ),
             child: Padding(
         padding: const EdgeInsets.all(20.0),
         child: ListView(
           children: [
             SizedBox(height: 200,),
              Center(child: Image(image: AssetImage("assets/images/logo.png"))),
             Text("Welcome to Newst",
               style: TextStyle(
               fontSize: 30,
               fontWeight: FontWeight.w700,
                 color: Color(0xff141414)
             ),),
             Text("Email",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16,color: Color(0xff141414)),),
             CustomTextFeild(controller: emailController,
                 hintText: "Email",
                 icon: Icons.email),
             Text("Password",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16,color: Color(0xff141414)),),
             CustomTextFeild(controller: passController,
               hintText: "Password",
               icon: Icons.lock,
               isPassword: true,),
             CustomButton(text: "Sign In",onPressed: ()async{
               if(formKey.currentState!.validate()){
                 UserModel? savedUser=await CatchRepo.getUser();
                 if(savedUser==null){
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("User not found !!")),
                   );
                 }
                 if(emailController.text==savedUser!.email &&
                 passController!.text==savedUser.password){
                   Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (context)=>OnBoardScreen()),);
                   SharedPreferences prefs=await SharedPreferences.getInstance();
                   prefs.setBool("login", true);
                 }else{
                   ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Invalid email or password !")),);
                 }
               }

             },),
             SizedBox(height:20 ,),
             RowButton(text: "Don't have an account?",
                 textButton: "sign up", screenName: SignUp(), ),

           ],
         ),
             ),
        ),
      ),
    );
  }
}
