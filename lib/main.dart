import 'package:finder_job/app/auth/login.dart';
import 'package:finder_job/app/auth/signup.dart';
import 'package:finder_job/app/contectUs.dart';
import 'package:finder_job/app/home.dart';
import 'package:finder_job/app/pages/profile/myproject.dart';
import 'package:finder_job/app/pages/project/addProject.dart';
import 'package:finder_job/app/pages/freelancer.dart';
import 'package:finder_job/app/pages/profile/profile.dart';
import 'package:finder_job/app/pages/project/editproject.dart';
import 'package:finder_job/app/pages/project/project.dart';
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

late SharedPreferences sharedPref;
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  sharedPref =await SharedPreferences.getInstance();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Finder Job app',
      initialRoute:sharedPref.getString("id")==null ? "login":"home",
      routes: {
        "login": (context) => Login(),
        "signup": (context) => SignUP(),
        "home": (context) => MyHomePage(),
         "profile":(context) => Profile(),
         "freelancer":(context) => FreeLancer(),
         "project":(context) => Project(),
         "add_project":(context) => AddProject(),
         "My_project":(context) => Myproject(),
          "contact":(context) => ContactPage(),
          "edit_project":(context) => EditProject(),
      },
    );
  }
}
