
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget{
  late final String email;
  late final String password;
  HomeScreen({required this.email, required this.password});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Home Page")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text("Email: $email", style: TextStyle(fontSize: 20)),
            SizedBox(height: 10),
            Text("Password: $password", style: TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
  
}