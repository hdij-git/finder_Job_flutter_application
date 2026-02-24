// import 'package:flutter/material.dart';
// import 'package:flutter/widgets.dart';
// import 'package:webandmobile/components/crud.dart';
// import 'package:webandmobile/components/customertextform.dart';
// import 'package:webandmobile/constant/linkApi.dart';

// class EditNotes extends StatefulWidget {
//   final notes;
//   const EditNotes({super.key, this.notes});

//   @override
//   State<EditNotes> createState() => _EditNotesState();
// }

// class _EditNotesState extends State<EditNotes> {
//   GlobalKey<FormState> formstate = GlobalKey<FormState>();
//   TextEditingController title = TextEditingController();
//   TextEditingController content = TextEditingController();
//   bool isLoading = false;
//   Curd _curd = Curd();

//   editNotes() async {
//     isLoading = true;
//     setState(() {});
//     var response = await _curd.postRequst(linkEdit,
//         {"title": title.text, "content": content.text, "id": widget.notes['notes_id'].toString()});
//     isLoading = false;
//     setState(() {});
//     if (response['status'] == "success") {
//       Navigator.of(context).pushReplacementNamed("home");
//     } else {}
//   }

//   @override
//   void initState() {
//     title.text = widget.notes['notes_title'];
//     content.text = widget.notes['notes_content'];
   
//     super.initState();
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//           title: Text("Edit Notes"),
//         ),
//         body: Container(
//           padding: EdgeInsets.all(10),
//           child: Form(
//             key: formstate,
//             child: ListView(
//               children: [
//                 CustomtextFormSign(hint: "Edit title", mycontroler: title),
//                 CustomtextFormSign(hint: "Edit content", mycontroler: content),
//                 Container(
//                   height: 20,
//                 ),
//                 MaterialButton(
//                   onPressed: () async {
//                     await editNotes();
//                   },
//                   child: Text("Edit"),
//                   textColor: Colors.white,
//                   color: Colors.blue,
//                 )
//               ],
//             ),
//           ),
//         ));
//   }
// }
