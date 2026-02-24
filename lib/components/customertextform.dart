import 'package:flutter/material.dart';

class CustomtextFormSign extends StatelessWidget {
  final String hint;
  final TextEditingController mycontroler;
  const CustomtextFormSign({super.key, required this.hint, required this.mycontroler});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(top: 10, bottom: 10),
      child: TextFormField(controller: mycontroler,
        decoration: InputDecoration(
            hintText: hint,
            contentPadding: EdgeInsets.symmetric(vertical: 8, horizontal: 10),
            border: OutlineInputBorder(
                borderSide: BorderSide(color: Colors.black, width: 1),
                borderRadius: BorderRadius.all(Radius.circular(10)))),
      ),
    );
  }
}
