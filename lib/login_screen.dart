

import 'package:flutter/material.dart';

import 'Home_screen.dart';

class LoginScreen extends StatelessWidget{
  @override
  Widget build(BuildContext context) {
    TextEditingController emailController=TextEditingController();
    TextEditingController passwordController=TextEditingController();
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Column(
        children: [
          TextField(
            controller: emailController,
            decoration: InputDecoration(
              hintText: 'Enter Email'
            ),
          ),

          SizedBox(height: 10,),

          TextField(
            controller: passwordController,
            decoration: InputDecoration(
                hintText: 'Enter Password'
            ),
          ),
          SizedBox(height: 10,),
          ElevatedButton(onPressed: (){
            if(emailController.text.isEmpty) {
              SnackBar(content: Text('Please Enter Your Email'));
            }else if(passwordController.text.isEmpty){
              SnackBar(content: Text('Please Enter Your Password'));
            }else{
              Navigator.push(context, MaterialPageRoute(builder: (context)=>HomeScreen(
                email: emailController.text,
                password: passwordController.text,
              )
              ));
            }
          }, child: Text("Submit"))
        ],
      ),
    );
  }

}