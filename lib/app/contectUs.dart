import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class ContactPage extends StatefulWidget {
  const ContactPage({super.key});

  @override
  State<ContactPage> createState() => _ContectPageState();
}


class _ContectPageState extends State<ContactPage> {
  final _formKey = GlobalKey<FormState>();

   final nameController = TextEditingController();
 

final subjectController =TextEditingController();

final emailController =TextEditingController();

final messageController =TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:  AppBar(
          backgroundColor: Color.fromARGB(255, 223, 81, 25),
          leading: IconButton(
            onPressed: () {
              Navigator.of(context)
                  .pushNamedAndRemoveUntil("home", (route) => false);
            },
            icon: Icon(
              AntDesign.arrowleft,
              color: Colors.white,
            ),
          ),
          title: Text("Contact ", style: TextStyle(color: Colors.white)),
        ),

body: Padding(padding: const EdgeInsets.fromLTRB(25.0, 40, 25, 0),
child: Form(key: _formKey,
  child: Column(
  children: [
    TextFormField(

controller: nameController,

decoration: const InputDecoration(

icon: const Icon(Icons.account_circle),
hintText: "name",
labelText: "name",

)),// InputDecoration 3. // TextFormField

SizedBox(height: 25,),
TextFormField(

controller: subjectController,

decoration: const InputDecoration(

icon:  Icon(Icons.subject_rounded), 

labelText: "Subject", ), // InputDecoration


), // TextFormField

SizedBox(height: 25,),
TextFormField(

controller: emailController,

decoration: const InputDecoration(

icon: const Icon(Icons.email),

hintText: "Email",

labelText:  "Email",

),// InputDecoration

) ,
SizedBox(height: 25,),

TextFormField(

controller: messageController,

decoration: const InputDecoration(

icon: const Icon(Icons.message),

hintText: 'Message',

labelText: "Message", // InputDecoration

) ) ,// TextFormField
 // TextFormField
 SizedBox(height: 30,),
 ElevatedButton(

onPressed: (){ },

child: Text( "Send",

style: TextStyle(fontSize: 20,color: Color.fromARGB(255, 231, 101, 13)),

 // Text

) )// ElevatedButton



  ],
)),
),
      
    );
  }
}