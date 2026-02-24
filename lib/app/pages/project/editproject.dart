// import 'package:finder_job/app/package/multi_dropdown.dart';
import 'package:finder_job/components/crud.dart';
import 'package:finder_job/constant/linkApi.dart';
import 'package:finder_job/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';
// import 'package:multi_dropdown/models/value_item.dart';
// import 'package:multi_dropdown/multiselect_dropdown.dart';

class EditProject extends StatefulWidget {
  final pro;
  const EditProject({super.key, this.pro});

  @override
  State<EditProject> createState() => _EditProjectState();
}

class _EditProjectState extends State<EditProject> {
  // final List<ValueItem> _selectedOptions = [];
  final _formKey = GlobalKey<FormState>();
  final tilteController = TextEditingController();
  final descriptionController = TextEditingController();
  final timeController = TextEditingController();
  final skills2Controller = TextEditingController();
    final skillsController = TextEditingController();
      final budgetController = TextEditingController();

  // final MultiSelectController skillsController = MultiSelectController();
  // final MultiSelectController budgetController = MultiSelectController();

  bool loading = false;
  Curd _curd = Curd();

  editproject() async {
    loading = true;
    setState(() {});
    var response = await _curd.postRequst(linkEditproject, {
      "title": tilteController.text,
      "description": descriptionController.text,
      "days": timeController.text,
      "skills2": skills2Controller.text,
      "skills": skillsController.text,
      "budget": budgetController.text,
      "id": sharedPref.getString("id"),
    });
    loading = false;
    setState(() {});
    if (response['status'] == "success") {
      Navigator.of(context).pushReplacementNamed("My_project");
    } else {}
  }
  

  @override
    void initState() {
     tilteController.text = widget.pro['title'];
    descriptionController.text = widget.pro['description'];
    timeController.text = widget.pro['days'];
    skills2Controller.text = widget.pro['skills2'];
    skillsController.text = widget.pro['skills'];
   budgetController.text = widget.pro['budget'];
   
    super.initState();
  }

  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          backgroundColor: Color.fromARGB(255, 223, 81, 25),
          leading: IconButton(
            onPressed: () {
              Navigator.of(context)
                  .pushNamedAndRemoveUntil("My_project", (route) => false);
            },
            icon: Icon(
              AntDesign.arrowleft,
              color: Colors.white,
            ),
          ),
          title: Text(
            "edit ",
            style: TextStyle(color: Colors.white),
          ),
        ),
        body: loading == true
            ? Center(
                child: CircularProgressIndicator(),
              )
            : SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: tilteController,
                        keyboardType: TextInputType.name,
                        decoration: inputDecoration(
                            prefixIcon: Icon(Icons.title),
                            hintText: 'Add your project title',
                            labelText: 'Tilte'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please fill this field';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                        controller: descriptionController,
                        keyboardType: TextInputType.text,
                        decoration: inputDecoration(
                            prefixIcon: Icon(Icons.pause_presentation),
                            hintText: 'Talk about your project',
                            labelText: 'Description'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please fill this field';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                        controller: timeController,
                        
                        keyboardType: TextInputType.text,
                        decoration: inputDecoration(
                            prefixIcon: Icon(Icons.timelapse),
                            hintText: 'what is your deadline',
                            labelText: 'Deadline'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please fill this field';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      TextFormField(
                        controller: skills2Controller,
                        keyboardType: TextInputType.text,
                        decoration: inputDecoration(
                            prefixIcon: Icon(Icons.streetview_outlined),
                            hintText: 'add what you need',
                            labelText: 'skills'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please fill this field';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      SizedBox(
                        height: 10,
                      ),
                      // MultiSelectDropDown(
                      //   // showClearIcon: true,
                      //   controller: skillsController,
                      //   onOptionSelected: (options) {
                      //     debugPrint(options.toString());
                      //   },
                      //   options: const <ValueItem>[
                          
                      //     ValueItem(label: 'PowerPoint', value: 'PowerPoint'),
                      //     ValueItem(
                      //         label: 'Interior design',
                      //         value: 'Interior design'),
                      //     ValueItem(label: 'CSS', value: 'CSS'),
                      //     ValueItem(label: 'Flutter', value: 'Flutter'),
                      //     ValueItem(label: 'php', value: 'php'),
                      //     ValueItem(label: 'laravel', value: 'laravel'),
                      //     ValueItem(label: 'html', value: 'html'),
                      //     ValueItem(label: 'android', value: 'android'),
                      //     ValueItem(
                      //         label: 'react native', value: 'react native'),
                      //     ValueItem(label: 'JavaScript', value: 'javascript'),
                      //   ],
                      //   maxItems: 6,
                      //   disabledOptions: const [
                      //     ValueItem(label: 'Option 1', value: '1')
                      //   ],
                      //   selectionType: SelectionType.multi,
                      //   chipConfig: const ChipConfig(wrapType: WrapType.wrap),
                      //   dropdownHeight: 300,
                      //   optionTextStyle: const TextStyle(fontSize: 16),
                      //   selectedOptionIcon: const Icon(Icons.check_circle),
                      // ),
                      TextFormField(
                        controller: skillsController,
                        keyboardType: TextInputType.text,
                        decoration: inputDecoration(
                            prefixIcon: Icon(Icons.streetview_outlined),
                            hintText: 'add what you need',
                            labelText: 'more skillls'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please fill this field';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      // MultiSelectDropDown(
                      //   controller: budgetController,
                      //   onOptionSelected: (List<ValueItem> selectedOptions) {},
                      //   options: const <ValueItem>[
                      //     ValueItem(label: '50\$-100\$', value: '50\$-100\$'),
                      //     ValueItem(label: '100\$-250\$', value: '100\$-250\$'),
                      //     ValueItem(label: '250\$-500\$', value: '250\$-500\$'),
                      //     ValueItem(
                      //         label: '500\$-1000\$', value: '500\$-1000\$'),
                      //     ValueItem(
                      //         label: '1000\$-2500\$', value: '1000\$-2500\$'),
                      //   ],
                      //   selectionType: SelectionType.single,
                      //   chipConfig: const ChipConfig(wrapType: WrapType.wrap),
                      //   dropdownHeight: 300,
                      //   optionTextStyle: const TextStyle(fontSize: 16),
                      //   selectedOptionIcon: const Icon(Icons.check_circle),
                      // ),
                      TextFormField(
                        controller:budgetController,
                        keyboardType: TextInputType.text,
                        decoration: inputDecoration(
                            prefixIcon: Icon(Icons.streetview_outlined),
                            hintText: '50\$-100\$',
                            labelText: 'what is your budget'),
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please fill this field';
                          }
                          return null;
                        },
                      ),
                      SizedBox(
                        height: 20,
                      ),
                      ElevatedButton(
                          style: ElevatedButton.styleFrom(
                              minimumSize: Size.fromHeight(50)),
                          onPressed: () async {
                            await editproject();
                          },
                          child: Text('Submit'))
                    ],
                  ),
                ),
              ));
  }

  InputDecoration inputDecoration({
    InputBorder? enabledBorder,
    InputBorder? border,
    Color? fillColor,
    bool? filled,
    Widget? prefixIcon,
    String? hintText,
    String? labelText,
  }) =>
      InputDecoration(
          enabledBorder: enabledBorder ??
              OutlineInputBorder(
                  borderSide: BorderSide(color: Colors.blueGrey, width: 2.0)),
          border: border ?? OutlineInputBorder(borderSide: BorderSide()),
          fillColor: fillColor ?? Colors.white,
          filled: filled ?? true,
          prefixIcon: prefixIcon,
          hintText: hintText,
          labelText: labelText);
}
