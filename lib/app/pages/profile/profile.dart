import 'package:finder_job/components/crud.dart';
import 'package:finder_job/constant/linkApi.dart';
import 'package:finder_job/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_vector_icons/flutter_vector_icons.dart';

class Profile extends StatefulWidget {
  const Profile({super.key});

  @override
  State<Profile> createState() => _ProfileState();
}

class _ProfileState extends State<Profile> {
  Curd curd = Curd();
  getUser() async {
    var response = await curd.postRequst(linkUserView, {"id": "id"});
    return response;
  }

  getMyFreelancer() async {
    var response = await curd
        .postRequst(linkIfreelancer, {"id": sharedPref.getString("id")});
    return response;
  }
  @override
  Widget build(BuildContext context) {
    double width = MediaQuery.of(context).size.width;
    double height = MediaQuery.of(context).size.height;
    return Stack(
      fit: StackFit.expand,
      children: [
        Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Color.fromARGB(255, 212, 87, 15),
                Color.fromRGBO(233, 108, 71, 1),
              ],
              begin: FractionalOffset.bottomCenter,
              end: FractionalOffset.topCenter,
            ),
          ),
        ),
        
        Scaffold(
          backgroundColor: Colors.transparent,
          body: ListView(children: [
             SingleChildScrollView(
            physics: BouncingScrollPhysics(),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 73),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [IconButton(onPressed: (){
                      Navigator.of(context).pushNamedAndRemoveUntil("home", (route) => false);
                    }, icon:  Icon(
                        AntDesign.arrowleft,
                        color: Colors.white,
                      ),),
                     Container(color: Colors.white,
                      child:  IconButton(
            icon: Icon(Icons.logout,color: Colors.red,),
            onPressed: () {
             Navigator.of(context).pushNamedAndRemoveUntil("login", (route) => false);
            },
          ),)
                      
                    ],
                  ),
                  SizedBox(
                    height: 20,
                  ),
                Positioned(bottom: 200,
                              top: 0,
                              left: 0,
                              right: 0,
                              child: Center(
                                child: Container(color: Colors.white,
                                  child: Image.asset(
                                    'assets/images/p1.png',
                                   height: 100,
                                   width: 100,
                                    fit: BoxFit.fitWidth,
                                  ),
                                ),
                              ),
                            ),
                  
                  Container(
                    height: height * 0.43,
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        double innerHeight = constraints.maxHeight;
                        double innerWidth = constraints.maxWidth;
                        return Stack(
                          fit: StackFit.expand,
                          children: [
                            
                            Positioned(
                              bottom: 0,
                              left: 0,
                              right: 0,
                              child: Container(
                                height: innerHeight * 0.72,
                                width: innerWidth,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors.white,
                                ),
                                child: Column(
                                  children: [
                                    SizedBox(
                                      height: 10,
                                    ),
                                    Text(
                                      '${sharedPref.getString('name')}',
                                      style: TextStyle(
                                        color: Color.fromRGBO(39, 105, 171, 1),
                                        fontFamily: 'Nunito',
                                        fontSize: 37,
                                      ),
                                    ),
                                    SizedBox(
                                      height: 5,
                                    ),
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Column(
                                          children: [
                                            Text(
                                              'age',
                                              style: TextStyle(
                                                color: Colors.grey[700],
                                                fontFamily: 'Nunito',
                                                fontSize: 25,
                                              ),
                                            ),
                                            Text(
                                              '${sharedPref.getString('')}',
                                              style: TextStyle(
                                                color: Color.fromRGBO(
                                                    39, 105, 171, 1),
                                                fontFamily: 'Nunito',
                                                fontSize: 25,
                                              ),
                                            ),
                                          ],
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 25,
                                            vertical: 8,
                                          ),
                                          child: Container(
                                            height: 50,
                                            width: 3,
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(100),
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ),
                                        Column(
                                          children: [
                                            Text(
                                              'Bio',
                                              style: TextStyle(
                                                color: Colors.grey[700],
                                                fontFamily: 'Nunito',
                                                fontSize: 25,
                                              ),
                                            ),
                                            Text(
                                              '${sharedPref.getString('bio')}',
                                              style: TextStyle(
                                                color: Color.fromRGBO(
                                                    39, 105, 171, 1),
                                                fontFamily: 'Nunito',
                                                fontSize: 25,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              top: 110,
                              right: 20,
                              child: Icon(
                                AntDesign.setting,
                                color: Colors.grey[700],
                                size: 30,
                              ),
                            ),
                            
                          ],
                        );
                      },
                    ),
                  ),
                  SizedBox(
                    height: 30,
                  ),
                  Container(
                    height: height * 0.5,
                    width: width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.white,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        children: [
                          SizedBox(
                            height: 20,
                          ),
                          Text(
                            'About',
                            style: TextStyle(
                              color: Color.fromRGBO(39, 105, 171, 1),
                              fontSize: 27,
                              fontFamily: 'Nunito',
                            ),
                          ),
                          Divider(
                            thickness: 2.5,
                          ),
                          SizedBox(
                            height: 10,
                          ),
                          MaterialButton(onPressed: (){},child: Container(child:Center(child:Text("ADD Project",style: TextStyle(color: const Color.fromARGB(246, 255, 255, 255)),) ,) ,
                          width: 250,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 212, 87, 15),
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),),
                        
                           SizedBox(
                            height: 10,
                          ),
                          MaterialButton(onPressed: (){   Navigator.of(context)
                  .pushNamedAndRemoveUntil("My_project", (route) => false);},child: Container(child:Center(child:Text("MY Project",style: TextStyle(color: const Color.fromARGB(246, 255, 255, 255)),) ,) ,
                          width: 250,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 212, 87, 15),
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),),
                        ],
                      ),
                    ),
                  )


                  ,
                   SizedBox(
                    height: 30,
                  ),
                  FutureBuilder(future: getMyFreelancer(), builder: (BuildContext context, AsyncSnapshot snapshot){
                    if (snapshot.hasData) {
                  if (snapshot.data['status'] == 'fail')
                    return Column(children: [SizedBox(height:50 ,) ,Center(child: Container(height: 50, color: Colors.white, child: MaterialButton(onPressed: (){},child: Container(child:Center(child:Text("ADD Freelancer",style: TextStyle(color: const Color.fromARGB(246, 255, 255, 255)),) ,) ,
                          width: 250,
                            height: 40,
                            decoration: BoxDecoration(
                              color: Color.fromARGB(255, 212, 87, 15),
                              borderRadius: BorderRadius.circular(30),
                            ),
                          ),),)  )],)  ;
                  return ListView.builder(
                      itemCount: snapshot.data['data'].length,
                      shrinkWrap: true,
                      physics: NeverScrollableScrollPhysics(),
                      itemBuilder: (context, i) {
                        return Container(
                    height: height * 0.5,
                    width: width,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      color: Colors.white,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 15),
                      child: Column(
                        children: [
                           Card(
                            color: Colors.white,
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: [
                ListTile(
                  title: Text( "${snapshot.data['data'][i]['fullname']}"),
                  horizontalTitleGap: 20,
                  leading: Text( "${snapshot.data['data'][i]['language']}"),
                  subtitle: Text(
                    "${snapshot.data['data'][i]['major']}",
                    style: TextStyle(color: Colors.black.withOpacity(0.6)),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Text(
                     "${snapshot.data['data'][i]['aboutme']}",
                    style: TextStyle(color: Colors.black.withOpacity(0.6)),
                  ),
                ),
                ButtonBar(
                  alignment: MainAxisAlignment.start,
                  children: [
                    Text("Education: ${snapshot.data['data'][i]['education']}"),
                    SizedBox(width: 10,),
                    Text( "Phone:  ${snapshot.data['data'][i]['phone']}"),
                    SizedBox(width: 10,),
                    Text( "Refernces: ${snapshot.data['data'][i]['references']}")
                  ],
                ),
                SizedBox(height: 20,),
                Text( "Experience: ${snapshot.data['data'][i]['workexperience']}"),
                SizedBox(height: 20,),
                SizedBox(height: 20,),
                Text( "Email: ${snapshot.data['data'][i]['email']}"),
                SizedBox(height: 10,),

                Image.asset('assets/card-sample-image-2.jpg'),
              ],
            ),
          ),
                        ],
                      ),
                    ),
                  )
;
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
              ),
            ),
          ),

          ],)
         
        )
      ],
    );
  }
}