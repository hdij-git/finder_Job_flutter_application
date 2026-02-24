import 'package:finder_job/app/auth/login.dart';
import 'package:finder_job/components/crud.dart';
import 'package:flutter/material.dart';

import 'package:finder_job/constant/linkApi.dart';

class SignUP extends StatefulWidget {
  const SignUP({super.key});

  @override
  State<SignUP> createState() => _SignUPState();
}

class _SignUPState extends State<SignUP> {
  GlobalKey<FormState> formstate = GlobalKey<FormState>();
  Curd _curd = Curd();
  TextEditingController name = TextEditingController();

  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  // TextEditingController passwordConfirm = TextEditingController();
  

  bool loading = false;
  signUp() async {
    loading = true;
    setState(() {
      
    });
    var response = await _curd.postRequst(linkSignUp,
        {"name": name.text, "email": email.text, "password": password.text});
        loading = false;
    setState(() {
      
    });
    if (response['stutas'] == 'success') {
      Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
    } else {
      print("SignUp Fail");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:loading ==true ? Center(child: CircularProgressIndicator(),): SingleChildScrollView(
        child: Form(
          key: formstate,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Column(
                children: <Widget>[
                  const SizedBox(height: 60.0),
                  const Text(
                    "Sign up",
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Text(
                    "Create your account",
                    style: TextStyle(fontSize: 15, color: Colors.grey[700]),
                  )
                ],
              ),
              Column(
                children: <Widget>[
                  TextField(
                    controller: name,
                    decoration: InputDecoration(
                        hintText: "Username",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide.none),
                        fillColor: Colors.purple.withOpacity(0.1),
                        filled: true,
                        prefixIcon: const Icon(Icons.person)),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: email,
                    decoration: InputDecoration(
                        hintText: "Email",
                        border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: BorderSide.none),
                        fillColor: Colors.purple.withOpacity(0.1),
                        filled: true,
                        prefixIcon: const Icon(Icons.email)),
                  ),
                  const SizedBox(height: 20),
                  TextField(
                    controller: password,
                    decoration: InputDecoration(
                      hintText: "Password",
                      border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(18),
                          borderSide: BorderSide.none),
                      fillColor: Colors.purple.withOpacity(0.1),
                      filled: true,
                      prefixIcon: const Icon(Icons.password),
                    ),
                    obscureText: true,
                  ),
                  const SizedBox(height: 20),
                  // TextField(
                  //   controller: passwordConfirm,
                  //   decoration: InputDecoration(
                  //     hintText: "Confirm Password",
                  //     border: OutlineInputBorder(
                  //         borderRadius: BorderRadius.circular(18),
                  //         borderSide: BorderSide.none),
                  //     fillColor: Colors.purple.withOpacity(0.1),
                  //     filled: true,
                  //     prefixIcon: const Icon(Icons.password),
                  //   ),
                  //   obscureText: true,
                  // ),
                ],
              ),
              Container(
                  padding: const EdgeInsets.only(top: 3, left: 3),
                  child: TextButton(
                    onPressed: () async {
                      await signUp();
                    },
                    child: const Text(
                      "Sign up",
                      style: TextStyle(fontSize: 20),
                    ),
                    style: ElevatedButton.styleFrom(
                      shape: const StadiumBorder(),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      backgroundColor: Colors.purple,
                    ),
                  )),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  const Text("Already have an account?"),
                  TextButton(
                      onPressed: () {
                        Navigator.of(context).pushAndRemoveUntil(
                            MaterialPageRoute(builder: (context) => Login()),
                            (route) => false);
                      },
                      child: const Text(
                        "Login",
                        style: TextStyle(color: Colors.purple),
                      ))
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
