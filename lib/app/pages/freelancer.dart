import 'package:finder_job/components/crud.dart';
import 'package:finder_job/constant/linkApi.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class FreeLancer extends StatefulWidget {
  const FreeLancer({super.key});

  @override
  State<FreeLancer> createState() => _FreeLancerState();
}

class _FreeLancerState extends State<FreeLancer> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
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
          title: Text("Choose from the best FreeLancer",style: TextStyle(color: Colors.white)),
        ),
        body: Center(child: SwipeList()));
  }
}

class SwipeList extends StatefulWidget {
  @override
  State<StatefulWidget> createState() {
    return ListItemWidget();
  }
}

class ListItemWidget extends State<SwipeList> {
  Curd curd = Curd();
  getFreelancer() async {
    var response = await curd.postRequst(linkFreelancerView, {"id": "id"});
    return response;
  }

  List items = getDummyList();

  @override
  Widget build(BuildContext context) {
    return Container(
        child: ListView(
      children: [
        FutureBuilder(
            future: getFreelancer(),
            builder: (BuildContext context, AsyncSnapshot snapshot) {
              if (snapshot.hasData) {
                return ListView.builder(
                    itemCount: snapshot.data['data'].length,
                    shrinkWrap: true,
                    physics: NeverScrollableScrollPhysics(),
                    itemBuilder: (context, i) {
                      return InkWell(
                        onTap: () {},
                        child: Card(
                          elevation: 5,
                          child: Container(
                            height: 100.0,
                            child: Row(
                              children: <Widget>[
                                Container(
                                  height: 100.0,
                                  width: 70.0,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(5),
                                          topLeft: Radius.circular(5)),
                                      image: DecorationImage(
                                          fit: BoxFit.cover,
                                          image: NetworkImage(
                                              "https://is2-ssl.mzstatic.com/image/thumb/Video2/v4/e1/69/8b/e1698bc0-c23d-2424-40b7-527864c94a8e/pr_source.lsr/268x0w.png"))),
                                ),
                                Container(
                                  height: 100,
                                  child: Padding(
                                    padding: EdgeInsets.fromLTRB(10, 2, 0, 0),
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: <Widget>[
                                        Text("${snapshot.data['data'][i]['fullname']}" ,style: TextStyle(fontSize: 15)),
                                        Padding(
                                          padding:
                                              EdgeInsets.fromLTRB(0, 3, 0, 3),
                                          child: Container(
                                            width: 30,
                                            decoration: BoxDecoration(
                                                border: Border.all(
                                                    color: Colors.teal),
                                                borderRadius: BorderRadius.all(
                                                    Radius.circular(10))),
                                            child: Text(
                                              "${snapshot.data['data'][i]['major']}",
                                              textAlign: TextAlign.center,
                                            ),
                                          ),
                                        ),
                                        Padding(
                                          padding:
                                              EdgeInsets.fromLTRB(0, 5, 0, 2),
                                          child: Container(
                                            width: 260,
                                            child: Text(
                                              "${snapshot.data['data'][i]['aboutme']}",
                                              style: TextStyle(
                                                  fontSize: 15,
                                                  color: Color.fromARGB(
                                                      255, 48, 48, 54)),
                                            ),
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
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
      ],
    ));
  }

  static List getDummyList() {
    List list = List.generate(2, (i) {
      return "Item ${i + 1}";
    });
    return list;
  }
}
