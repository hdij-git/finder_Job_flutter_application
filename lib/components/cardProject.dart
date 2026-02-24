import 'package:flutter/material.dart';

class CardProject extends StatelessWidget {
  final void Function()? ontap;
//  final void Function()? onDelete;
  final String title;
  final String description;
  // final String notesImage;
  const CardProject({
    super.key,
    required this.ontap,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: ontap,
      child: Card(
         margin: EdgeInsets.all(10),
            elevation: 20,
            shape: RoundedRectangleBorder(
                side: BorderSide(
                    color: Color.fromARGB(255, 223, 115, 15), width: 3),
                borderRadius: BorderRadius.all(Radius.circular(15))),
            shadowColor: Colors.green[100],
        child: Column(
          children: [
            Expanded(
               child: ListTile( leading: Icon(Icons.album, color: Colors.cyan, size: 45)),
            ),
            Expanded(
              child: ListTile(
                title: Text("$title"),
                subtitle: Text("$description"),
                
              ),
              flex: 2,
            )
          ],
        ),
      ),
    );
     
  }
}
