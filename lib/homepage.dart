import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_userauthentication/login.dart';
import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  void logOut()async{
    try{
      await FirebaseAuth.instance.signOut();
      print("User signed out");
      Navigator.push(context, MaterialPageRoute(builder: (context)=>LoginPage()));
    }catch(e){

    }
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home page"),
        actions: [IconButton(onPressed: () {
          logOut();
        }, icon: Icon(Icons.logout))],
      ),
      body: Center(child: Text("Homepage"),),
    );
  }
}
