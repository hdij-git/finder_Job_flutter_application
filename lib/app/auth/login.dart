import 'dart:convert';

import 'package:finder_job/app/auth/signup.dart';
// import 'package:finder_job/components/crud.dart';
// import 'package:finder_job/constant/linkApi.dart';
import 'package:finder_job/main.dart';
import 'package:http/http.dart' as http;
import 'package:flutter/material.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final GlobalKey<FormState> formkey = GlobalKey<FormState>();
  TextEditingController email = TextEditingController();
  TextEditingController password = TextEditingController();
  bool loading = false;
  Future<void> login(String email, String password) async {
    final response = await http.post(
      Uri.parse("http://127.0.0.1/dashboard/finderJob/auth/login.php"),
      body: {'email': email, 'password': password},
    );

    final responseData = json.decode(response.body);
    if (responseData['status'] == 'success') {
      sharedPref.setString("id", responseData['data']['id'].toString());
      sharedPref.setString("name", responseData['data']['name'].toString());
      sharedPref.setString("email", responseData['data']['email'].toString());
      // Handle successful login
      Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
    } else {
      // Handle login error
      print('Login failed: ${responseData['message']}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: loading == true
          ? Center(
              child: CircularProgressIndicator(),
            )
          : Container(
              key: formkey,
              margin: const EdgeInsets.all(24),
              child: Form(
                key: formkey,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _header(context),
                    _inputField(context),
                    _forgotPassword(context),
                    _signup(context),
                  ],
                ),
              )),
    );
  }

  _header(context) {
    return const Column(
      children: [
        Text(
          "Welcome Back",
          style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
        ),
        Text("Enter your credential to login"),
      ],
    );
  }

  _inputField(context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextFormField(
          controller: email,
          validator: (val) => val!.isEmpty ? 'Invalid email ' : null,
          decoration: InputDecoration(
              hintText: "Email",
              border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(18),
                  borderSide: BorderSide.none),
              fillColor: Colors.purple.withOpacity(0.1),
              filled: true,
              prefixIcon: const Icon(Icons.person)),
        ),
        const SizedBox(height: 10),
        TextFormField(
          controller: password,
          validator: (val) => val!.isEmpty ? 'Invalid Password ' : null,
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
        const SizedBox(height: 10),
        loading
            ? Center(
                child: CircularProgressIndicator(),
              )
            : MaterialButton(
                onPressed: () async {
                  if (formkey.currentState!.validate()) {
                    await login(email.text, password.text);
                  }
                },
                child: const Text(
                  "Login",
                  style: TextStyle(fontSize: 20),
                ),
              )
      ],
    );
  }

  _forgotPassword(context) {
    return TextButton(
      onPressed: () {},
      child: const Text(
        "Forgot password?",
        style: TextStyle(color: Colors.purple),
      ),
    );
  }

  _signup(context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text("Dont have an account? "),
        TextButton(
            onPressed: () {
              Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => SignUP()),
                  (route) => false);
            },
            child: const Text(
              "Sign Up",
              style: TextStyle(color: Colors.purple),
            ))
      ],
    );
  }
}
