import 'package:flutter/material.dart';
import 'package:newst/models/catch_repo.dart';
import 'package:newst/screens/login.dart';
import 'package:newst/screens/on_board_screen.dart';
import 'package:newst/widgets/custom_button.dart';
import 'package:newst/widgets/custom_text_feild.dart';
import 'package:newst/models/user_model.dart';
import 'package:newst/widgets/row_button.dart';

class SignUp extends StatelessWidget {
   SignUp({super.key});

  final TextEditingController emailController=TextEditingController();
  final TextEditingController passwordController=TextEditingController();
  final TextEditingController isPassword=TextEditingController();
  final GlobalKey<FormState> formKey=GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return  Scaffold(
      body: Form(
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
                  SizedBox(height: 150),
                  Center(child: Image(image: AssetImage("assets/images/logo.png"))),
                  Text("Welcome to Newst ",
                    style: TextStyle(
                        fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xff141414),
                    ),
                  ),
                  Text("Email",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16,color: Color(0xff141414)),),
                CustomTextFeild(controller: emailController,
                    hintText: "Email",
                    icon: Icons.email),

                  SizedBox(height: 20,),
                  Text("Password",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16,color: Color(0xff141414)),),

                  CustomTextFeild(controller: passwordController,
                      hintText: "Password",
                      icon: Icons.visibility,
                    isPassword: true,),

                  SizedBox(height: 20,),

                  Text("Confirm Password",style: TextStyle(fontWeight: FontWeight.w700,fontSize: 16,color: Color(0xff141414)),),
                  CustomTextFeild(controller: isPassword,
                      hintText: "Confirm Password",
                      icon: Icons.lock,isPassword: true,),

                  CustomButton(
                    text: "Sing up",
                    onPressed: ()async{
                    if(formKey.currentState!.validate()){
                      if(passwordController.text!=isPassword.text){
                        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("password doesn't match !")),);
                      } else
                        {
                          UserModel user=UserModel(
                              email: emailController.text,
                              password: passwordController.text
                          );
                          await CatchRepo.saveUser(user);
                          Navigator.pushReplacement(
                            context,
                            MaterialPageRoute(builder: (context) => OnBoardScreen()),
                          );

                        }
                    }
                  }
                  ),
                  RowButton(text: "Do you have an account?",
                      textButton: "Sing In",
                    screenName: Login(),
                  ),


              ] ),
          ),
          ),
        ),
      );

  }
}
