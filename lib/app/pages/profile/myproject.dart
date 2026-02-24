import 'package:finder_job/app/pages/project/editproject.dart';
import 'package:finder_job/app/pages/project/projectDetials.dart';
import 'package:finder_job/components/crud.dart';
import 'package:finder_job/constant/linkApi.dart';
import 'package:finder_job/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class Myproject extends StatefulWidget {
  const Myproject({super.key});

  @override
  State<Myproject> createState() => _MyprojectState();
}

class _MyprojectState extends State<Myproject> {
  Curd curd = Curd();
  getMyProject() async {
    var response = await curd
        .postRequst(linkMyProject, {"id": sharedPref.getString("id")});
    return response;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.of(context).pushNamed("add_project");
          },
          child: Icon(
            Icons.add,
            color: Colors.white,
          ),
          backgroundColor: Color.fromARGB(255, 223, 81, 25),
        ),
        appBar: AppBar(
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
          title: Text("About me", style: TextStyle(color: Colors.white)),
        ),
        body: ListView(children: [
          FutureBuilder(
              future: getMyProject(),
              builder: (BuildContext context, AsyncSnapshot snapshot) {
                if (snapshot.hasData) {
                  if (snapshot.data['status'] == 'fail')
                    return Column(
                      children: [
                        SizedBox(
                          height: 200,
                        ),
                        Center(
                            child: Text(
                          "You Don't have Projects",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Colors.deepOrange[400]),
                        ))
                      ],
                    );
                  return ListView.builder(
                      itemCount: snapshot.data['data'].length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, i) {
                        return InkWell(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => ProjectDetials(
                                      project: snapshot.data['data'][i],
                                    )));
                          },
                          child: Card(
                            margin: EdgeInsets.all(10),
                            elevation: 20,
                            shape: RoundedRectangleBorder(
                                side: BorderSide(
                                    color: Color.fromARGB(255, 223, 115, 15),
                                    width: 3),
                                borderRadius:
                                    BorderRadius.all(Radius.circular(15))),
                            shadowColor: Colors.green[100],
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: <Widget>[
                                IconButton(
                                  onPressed: () {
                                    Navigator.of(context).push(MaterialPageRoute(
                                    builder: (context) => EditProject(
                                          pro: snapshot.data['data'][i],
                                        )));
                                  },
                                  icon: Icon(Icons.edit_document),
                                  color: Colors.blueAccent[400],
                                ),
                                Expanded(
                                    child: ListTile(
                                        leading: Icon(Icons.album,
                                            color: Color.fromARGB(
                                                255, 243, 102, 8),
                                            size: 45))),
                                Expanded(
                                  child: ListTile(
                                    title: Text(
                                        "${snapshot.data['data'][i]['title']}",
                                        style: TextStyle(fontSize: 20)),
                                    subtitle: Text(
                                        "${snapshot.data['data'][i]['description']}"),
                                  ),
                                  flex: 2,
                                ),
                                IconButton(onPressed: ()async{
                                  var response =await curd.postRequst(linkDeleteproject,{
                                    "id":snapshot.data['data'][i]['user_id'].toString()

                                  });
                                  if(response['status']=="success"){
                                    Navigator.of(context).pushReplacementNamed("My_project");
                                  }
                                }, icon: Icon(Icons.delete_forever_outlined))
                              ],
                            ),
                          ),
                        );
                      });
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(
                    child: Text("Loading ...."),
                  );
                }
                return Center(
                  child: Text("Loading ...."),
                );
              }),
          //         Card(
          //    margin: EdgeInsets.all(10),
          //       elevation: 20,
          //       shape: RoundedRectangleBorder(
          //           side: BorderSide(
          //               color: Color.fromARGB(255, 223, 115, 15), width: 3),
          //           borderRadius: BorderRadius.all(Radius.circular(15))),
          //       shadowColor: Colors.green[100],
          //   child: Column(
          //     children: [
          //       Expanded(
          //          child: ListTile( leading: Icon(Icons.album, color: Colors.cyan, size: 45)),
          //       ),
          //       Expanded(
          //         child: ListTile(
          //           title: Text("one",style: TextStyle(fontSize: 20)),
          //           subtitle: Text("hello"),

          //         ),
          //         flex: 2,
          //       )
          //     ],
          //   ),
          // ),
        ]));
  }
}
