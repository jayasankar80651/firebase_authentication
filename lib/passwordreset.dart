import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_userauthentication/login.dart';
import 'package:flutter/material.dart';

class PasswordReset extends StatefulWidget {
  const PasswordReset({super.key});

  @override
  State<PasswordReset> createState() => _PasswordResetState();
}

class _PasswordResetState extends State<PasswordReset> {
  TextEditingController emailController = TextEditingController();
  bool isloading = false;
  String? errorMessage;

  Future<void> _sendpasswordRestEmail() async {
    setState(() {
      isloading = true;
      errorMessage = null;
    });
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(
        email: emailController.text.trim(),
      );
      setState(() {
        isloading = false;
      });
      _showDialog("password reset email sent! please check your inbox");
    } on FirebaseAuthException catch (e) {
      setState(() {
        isloading=false;
      });
      _showDialog(e.message??"an error occures");
    }
  }
  void _showDialog(String message){
    showDialog(context: context, builder: (context)=>AlertDialog(
      title: Text( "notification"),
      content: Text(message),
      actions: [
        TextButton(onPressed: (){
          Navigator.pop(context);
        }, child: Text("Ok"))
      ],
    ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Reset your password"),
        backgroundColor: Colors.blue,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back),
        ),
      ),
      body: Column(
        children: [
          Text("Enter your email id associated with your account:"),
          SizedBox(height: 10),
          TextField(
            controller: emailController,
            decoration: InputDecoration(
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
              ),
            ),
          ),
          SizedBox(height: 10),
          ElevatedButton(onPressed: () {
            _sendpasswordRestEmail();
          }, child: Text("submit")),
          SizedBox(height: 5),
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => LoginPage()),
              );
            },
            child: Text("Return to login"),
          ),
        ],
      ),
    );
  }
}
