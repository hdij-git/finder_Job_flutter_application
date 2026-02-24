// import 'dart:io';

// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:webandmobile/components/crud.dart';
// import 'package:webandmobile/components/customertextform.dart';
// import 'package:webandmobile/constant/linkApi.dart';

// class AddNotes extends StatefulWidget {
//   const AddNotes({super.key});

//   @override
//   State<AddNotes> createState() => _AddNotesState();
// }

// class _AddNotesState extends State<AddNotes> {
//   File? myfile;
//   GlobalKey<FormState> formstate = GlobalKey<FormState>();
//   TextEditingController title = TextEditingController();
//   TextEditingController content = TextEditingController();
//   bool isLoading = false;
//   Curd _curd = Curd();

//   addNotes() async {

//     isLoading = true;
//     setState(() {});
//     var response = await _curd.postRequstWithFile(linkAdd,
//         {"title": title.text, "content": content.text, "id": "notes_users"},myfile!);
//     isLoading = false;
//     setState(() {});
//     if (response['status'] == "success") {
//       Navigator.of(context).pushReplacementNamed("home");
//     } else {}
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text("Add Notes"),
//       ),
//       body: isLoading == true
//           ? Center(
//               child: CircularProgressIndicator(),
//             )
//           : Container(
//               padding: EdgeInsets.all(10),
//               child: Form(
//                 key: formstate,
//                 child: ListView(
//                   children: [
//                     CustomtextFormSign(hint: "Add title", mycontroler: title),
//                     CustomtextFormSign(
//                         hint: "Add content", mycontroler: content),
//                     Container(
//                       height: 20,
//                     ),
//                     MaterialButton(
//                       onPressed: () async {
//                         showModalBottomSheet(
//                             context: context,
//                             builder: (context) => Container(
//                                   height: 100,
//                                   child: Column(
//                                     children: [
//                                       InkWell(
//                                         onTap: () async {
//                                           XFile? xfile = await ImagePicker() .pickImage(source: ImageSource.gallery);
//                                           myfile = File(xfile!.path);
//                                         },
//                                         child: Container(
//                                           width: double.infinity,
//                                           alignment: Alignment.center,
//                                           child: Text(
//                                             "from gallery ",
//                                             style: TextStyle(fontSize: 20),
//                                           ),
//                                         ),
//                                       ),
//                                       InkWell(
//                                         onTap: () async {
//                                           XFile? xfile = await ImagePicker()
//                                               .pickImage(
//                                                   source: ImageSource.camera);
//                                           myfile = File(xfile!.path);
//                                         },
//                                         child: Container(
//                                           width: double.infinity,
//                                           alignment: Alignment.center,
//                                           child: Text(
//                                             "from camera ",
//                                             style: TextStyle(fontSize: 20),
//                                           ),
//                                         ),
//                                       )
//                                     ],
//                                   ),
//                                 ));
//                       },
//                       child: Text("Choose Image"),
//                       textColor: Colors.white,
//                       color: Colors.blue,
//                     ),
//                     Container(
//                       height: 20,
//                     ),
//                     MaterialButton(
//                       onPressed: () async {
//                         await addNotes();
//                       },
//                       child: Text("Add"),
//                       textColor: Colors.white,
//                       color: Colors.blue,
//                     )
//                   ],
//                 ),
//               ),
//             ),
//     );
//   }
// }
