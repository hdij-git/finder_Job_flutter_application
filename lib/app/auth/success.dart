import 'package:flutter/material.dart';

class Success extends StatefulWidget {
  const Success({super.key});

  @override
  State<Success> createState() => _SuccessState();
}

class _SuccessState extends State<Success> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(children: [
        Center(child: Text("your account   is success create you can now sigin"),)
        ,
        MaterialButton(textColor: Colors.white,color: Colors.blue,
          onPressed: (){
            Navigator.of(context).pushNamedAndRemoveUntil("login", (route) => false);
          },child: Text("Login"),)
      ],),
    );
  }
}